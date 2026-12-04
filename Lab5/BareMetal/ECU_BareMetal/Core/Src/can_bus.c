/**
 * @file    can_bus.c
 * @brief   Pilote CAN du banc (bxCAN, CAN1) : filtres, réception par interruption,
 *          émission avec file logicielle, diagnostic.
 *
 * ---------------------------------------------------------------------------
 * RAPPEL : COMMENT FONCTIONNE LE CONTRÔLEUR bxCAN DU STM32
 * ---------------------------------------------------------------------------
 *
 *            CAN_H / CAN_L
 *                 |
 *          [ transceiver TJA1051 ]   (CAN Pal : convertit 3,3 V <-> différentiel)
 *              TX |  ^ RX
 *                 v  |
 *   +-------------------------------------------+
 *   | bxCAN                                      |
 *   |  émission : 3 boîtes (mailboxes) 0, 1, 2   |  <- HAL_CAN_AddTxMessage()
 *   |  réception : filtres (14 bancs)            |
 *   |              -> FIFO 0 (3 trames)          |  -> interruption RX0
 *   |              -> FIFO 1 (3 trames)          |
 *   |  ESR : compteurs TEC/REC, code LEC          |
 *   +-------------------------------------------+
 *
 * Émission : on dépose une trame dans une boîte libre ; le matériel s'occupe
 * de l'arbitrage, de l'acquittement (ACK) et des retransmissions. Quand une
 * boîte se libère, une interruption « TX mailbox empty » est levée.
 *
 * Réception : le matériel compare l'identifiant de chaque trame du bus aux
 * filtres. Si un filtre l'accepte, la trame est rangée dans la FIFO 0 et une
 * interruption est levée. La FIFO ne contient que 3 trames : il faut la vider
 * rapidement, sinon les trames suivantes sont perdues (overrun).
 *
 * Bit timing (500 kbit/s avec APB1 = 80 MHz) :
 *   tq = Prescaler / f_APB1 = 10 / 80 MHz = 125 ns
 *   1 bit = SYNC (1 tq) + BS1 (13 tq) + BS2 (2 tq) = 16 tq = 2 µs -> 500 kbit/s
 *   point d'échantillonnage = (1 + 13) / 16 = 87,5 % (valeur recommandée CiA)
 *   Si une carte tourne à une autre fréquence APB1, son débit sera faux et
 *   tout le bus verra des erreurs de forme ou de bourrage.
 * ---------------------------------------------------------------------------
 */
#include "can_bus.h"
#include "app.h"
#include "section_critique.h"

/* Handle créé par CubeMX dans main.c. */
extern CAN_HandleTypeDef hcan1;

/* ===========================================================================
 * File d'émission logicielle (tampon circulaire)
 *
 *  s_file[]     : CAN_TX_FILE_TAILLE cases
 *  s_tete       : prochaine case à LIRE (la plus ancienne trame)
 *  s_nb         : nombre de trames en attente
 *  case d'écriture = (s_tete + s_nb) modulo taille
 *
 *  La file est modifiée à la fois par le code principal (can_bus_envoyer) et
 *  par l'interruption CAN1 TX (vider_file). Toute modification dans le code
 *  principal se fait donc en SECTION CRITIQUE (interruptions masquées), sinon
 *  l'interruption pourrait lire s_nb pendant qu'on le modifie.
 * ======================================================================== */
typedef struct
{
    uint16_t id;
    uint8_t  dlc;
    uint8_t  donnees[8];
} TrameTx;

static TrameTx  s_file[CAN_TX_FILE_TAILLE];
static uint8_t  s_tete = 0u;
static uint8_t  s_nb = 0u;

static CanStats s_stats = {0u, 0u, 0u, 0u};

/* Les fonctions section_critique_entrer()/sortir() masquent les interruptions
 * le temps de modifier la file (voir section_critique.h). */

/* ---------------------------------------------------------------------------
 * Dépose une trame dans une boîte d'émission libre du matériel.
 * Précondition : au moins une boîte est libre (vérifié par l'appelant).
 * ------------------------------------------------------------------------- */
static HAL_StatusTypeDef deposer(const TrameTx *t)
{
    CAN_TxHeaderTypeDef entete;
    uint32_t boite = 0u;                 /* numéro de la boîte choisie par le HAL */
    HAL_StatusTypeDef st;

    entete.StdId              = t->id;
    entete.ExtId              = 0u;
    entete.IDE                = CAN_ID_STD;     /* identifiant 11 bits      */
    entete.RTR                = CAN_RTR_DATA;   /* trame de données         */
    entete.DLC                = t->dlc;
    entete.TransmitGlobalTime = DISABLE;

    st = HAL_CAN_AddTxMessage(&hcan1, &entete, t->donnees, &boite);
    if (st == HAL_OK)
    {
        s_stats.nb_tx++;
    }
    return st;
}

/* ---------------------------------------------------------------------------
 * Transfère les trames en attente vers les boîtes libres.
 * Appelée UNIQUEMENT sous interruption CAN1 TX (donc jamais interrompue par
 * le code principal) : pas besoin de section critique ici.
 * ------------------------------------------------------------------------- */
static void vider_file(void)
{
    while ((s_nb > 0u) && (HAL_CAN_GetTxMailboxesFreeLevel(&hcan1) > 0u))
    {
        (void)deposer(&s_file[s_tete]);
        s_tete = (uint8_t)((s_tete + 1u) % CAN_TX_FILE_TAILLE);
        s_nb--;
    }
}

/* ===========================================================================
 * Initialisation
 * ======================================================================== */

/*
 * Filtres en mode LISTE, échelle 16 bits.
 *
 * Un banc de filtres contient deux registres de 32 bits. En échelle 16 bits,
 * chaque registre contient deux « mots » de 16 bits, soit 4 identifiants
 * exacts par banc. Format d'un mot (manuel de référence RM0351, bxCAN) :
 *
 *     15 ........ 5   4     3     2 .. 0
 *     [ STID[10:0] ] [RTR] [IDE] [EXID[17:15]]
 *
 * Pour une trame standard de données (RTR = 0, IDE = 0), le mot vaut id << 5.
 *
 * Dans la structure du HAL :
 *     FilterIdHigh / FilterIdLow         -> registre FR1 (2 identifiants)
 *     FilterMaskIdHigh / FilterMaskIdLow -> registre FR2 (2 identifiants)
 * En mode liste, les champs « Mask » contiennent eux aussi des identifiants :
 * leur nom est trompeur.
 *
 * Attention : un filtre n'est PAS une priorité. La priorité sur le bus est
 * décidée par l'arbitrage (identifiant le plus petit). Le filtre décide
 * seulement si CETTE carte garde la trame ou l'ignore.
 */
static HAL_StatusTypeDef configurer_filtres_liste(const uint16_t ids[], uint8_t nb_ids)
{
    HAL_StatusTypeDef st = HAL_OK;
    uint8_t banc = 0u;
    uint8_t i = 0u;

    while ((i < nb_ids) && (st == HAL_OK))
    {
        uint32_t mots[4];
        uint8_t k;
        CAN_FilterTypeDef f;

        /* Remplit les 4 mots du banc. S'il reste moins de 4 identifiants, on
         * répète le dernier : un doublon est sans effet. */
        for (k = 0u; k < 4u; k++)
        {
            uint8_t j = ((uint8_t)(i + k) < nb_ids) ? (uint8_t)(i + k) : (uint8_t)(nb_ids - 1u);
            mots[k] = ((uint32_t)ids[j] & 0x7FFu) << 5u;
        }

        f.FilterBank           = banc;
        f.FilterMode           = CAN_FILTERMODE_IDLIST;
        f.FilterScale          = CAN_FILTERSCALE_16BIT;
        f.FilterIdHigh         = mots[0];
        f.FilterIdLow          = mots[1];
        f.FilterMaskIdHigh     = mots[2];
        f.FilterMaskIdLow      = mots[3];
        f.FilterFIFOAssignment = CAN_RX_FIFO0;
        f.FilterActivation     = ENABLE;
        f.SlaveStartFilterBank = 14u;       /* ignoré sur les STM32 à un seul CAN */

        st = HAL_CAN_ConfigFilter(&hcan1, &f);
        banc++;
        i = (uint8_t)(i + 4u);
    }
    return st;
}

/*
 * Filtre « tout accepter » : un seul banc en mode MASQUE 32 bits avec un
 * masque nul (aucun bit n'est comparé). Pratique pour espionner le bus,
 * mais chaque trame du bus coûte alors une interruption.
 */
static HAL_StatusTypeDef configurer_filtre_tout(void)
{
    CAN_FilterTypeDef f;

    f.FilterBank           = 0u;
    f.FilterMode           = CAN_FILTERMODE_IDMASK;
    f.FilterScale          = CAN_FILTERSCALE_32BIT;
    f.FilterIdHigh         = 0u;
    f.FilterIdLow          = 0u;
    f.FilterMaskIdHigh     = 0u;
    f.FilterMaskIdLow      = 0u;
    f.FilterFIFOAssignment = CAN_RX_FIFO0;
    f.FilterActivation     = ENABLE;
    f.SlaveStartFilterBank = 14u;

    return HAL_CAN_ConfigFilter(&hcan1, &f);
}

HAL_StatusTypeDef can_bus_init(const uint16_t ids[], uint8_t nb_ids)
{
    HAL_StatusTypeDef st;

    if (nb_ids > CAN_NB_IDS_MAX)
    {
        st = HAL_ERROR;
    }
    else if ((nb_ids == 0u) || (ids == NULL))
    {
        st = configurer_filtre_tout();
    }
    else
    {
        st = configurer_filtres_liste(ids, nb_ids);
    }

    /* HAL_CAN_Start fait passer le contrôleur du mode initialisation au mode
     * normal : il se synchronise sur le bus (11 bits récessifs) puis participe. */
    if (st == HAL_OK)
    {
        st = HAL_CAN_Start(&hcan1);
    }

    /* Interruptions : trame en attente dans la FIFO 0, boîte d'émission libérée. */
    if (st == HAL_OK)
    {
        st = HAL_CAN_ActivateNotification(&hcan1,
                                          CAN_IT_RX_FIFO0_MSG_PENDING | CAN_IT_TX_MAILBOX_EMPTY);
    }
    return st;
}

/* ===========================================================================
 * Émission
 * ======================================================================== */
HAL_StatusTypeDef can_bus_envoyer(uint16_t id, const uint8_t donnees[], uint8_t dlc)
{
    HAL_StatusTypeDef st;
    TrameTx t;
    uint8_t i;
    uint32_t primask;

    if ((dlc > 8u) || (donnees == NULL))
    {
        st = HAL_ERROR;                     /* paramètre invalide */
    }
    else
    {
        /* Copie locale : l'appelant peut réutiliser son tableau dès le retour. */
        t.id  = (uint16_t)(id & 0x7FFu);
        t.dlc = dlc;
        for (i = 0u; i < 8u; i++)
        {
            t.donnees[i] = (i < dlc) ? donnees[i] : 0u;
        }

        primask = section_critique_entrer();

        if ((s_nb == 0u) && (HAL_CAN_GetTxMailboxesFreeLevel(&hcan1) > 0u))
        {
            /* Cas normal : file vide et boîte libre -> directement au matériel.
             * (Si la file n'est pas vide, on passe derrière les trames en
             * attente pour conserver l'ordre d'émission.) */
            st = deposer(&t);
        }
        else if (s_nb < CAN_TX_FILE_TAILLE)
        {
            uint8_t ecriture = (uint8_t)((s_tete + s_nb) % CAN_TX_FILE_TAILLE);
            s_file[ecriture] = t;
            s_nb++;
            if (s_nb > s_stats.max_file_tx)
            {
                s_stats.max_file_tx = s_nb;
            }
            st = HAL_OK;
        }
        else
        {
            /* File pleine : le bus est saturé ou plus personne n'acquitte nos
             * trames (carte seule, câble débranché). On perd la trame et on
             * le compte. */
            s_stats.nb_rejets_tx++;
            st = HAL_BUSY;
        }

        section_critique_sortir(primask);
    }
    return st;
}

/*
 * Rappels du HAL appelés par HAL_CAN_IRQHandler() (interruption CAN1 TX)
 * quand une boîte se libère : trame envoyée avec succès ou abandonnée.
 * Ces fonctions sont déclarées « __weak » dans le HAL ; les définir ici
 * remplace la version vide.
 */
void HAL_CAN_TxMailbox0CompleteCallback(CAN_HandleTypeDef *hcan) { (void)hcan; vider_file(); }
void HAL_CAN_TxMailbox1CompleteCallback(CAN_HandleTypeDef *hcan) { (void)hcan; vider_file(); }
void HAL_CAN_TxMailbox2CompleteCallback(CAN_HandleTypeDef *hcan) { (void)hcan; vider_file(); }
void HAL_CAN_TxMailbox0AbortCallback(CAN_HandleTypeDef *hcan)    { (void)hcan; vider_file(); }
void HAL_CAN_TxMailbox1AbortCallback(CAN_HandleTypeDef *hcan)    { (void)hcan; vider_file(); }
void HAL_CAN_TxMailbox2AbortCallback(CAN_HandleTypeDef *hcan)    { (void)hcan; vider_file(); }

/* ===========================================================================
 * Réception
 * ======================================================================== */

/*
 * Appelée par HAL_CAN_IRQHandler() (interruption CAN1 RX0) lorsqu'au moins
 * une trame attend dans la FIFO 0. On vide toute la FIFO (jusqu'à 3 trames).
 *
 * app_can_reception() s'exécute donc SOUS INTERRUPTION : elle doit être
 * courte (quelques µs), ne jamais attendre, ne jamais appeler printf.
 * Elle copie la trame et c'est tout ; le traitement se fait ailleurs.
 */
void HAL_CAN_RxFifo0MsgPendingCallback(CAN_HandleTypeDef *hcan)
{
    CAN_RxHeaderTypeDef entete;
    uint8_t donnees[8];

    while (HAL_CAN_GetRxFifoFillLevel(hcan, CAN_RX_FIFO0) > 0u)
    {
        if (HAL_CAN_GetRxMessage(hcan, CAN_RX_FIFO0, &entete, donnees) != HAL_OK)
        {
            break;
        }
        /* On ignore les trames étendues (29 bits) et les trames de requête (RTR). */
        if ((entete.IDE == CAN_ID_STD) && (entete.RTR == CAN_RTR_DATA))
        {
            s_stats.nb_rx++;
            app_can_reception((uint16_t)entete.StdId, donnees, (uint8_t)entete.DLC);
        }
    }
}

/* ===========================================================================
 * Diagnostic
 * ======================================================================== */
CanEtat can_bus_etat(void)
{
    CanEtat etat;
    uint32_t esr = hcan1.Instance->ESR;     /* une seule lecture du registre */

    etat.tec     = (uint8_t)((esr & CAN_ESR_TEC) >> CAN_ESR_TEC_Pos);
    etat.rec     = (uint8_t)((esr & CAN_ESR_REC) >> CAN_ESR_REC_Pos);
    etat.lec     = (uint8_t)((esr & CAN_ESR_LEC) >> CAN_ESR_LEC_Pos);
    etat.passif  = ((esr & CAN_ESR_EPVF) != 0u) ? 1u : 0u;
    etat.bus_off = ((esr & CAN_ESR_BOFF) != 0u) ? 1u : 0u;
    return etat;
}

CanStats can_bus_stats(void)
{
    CanStats copie;
    uint32_t primask = section_critique_entrer();   /* copie cohérente */
    copie = s_stats;
    section_critique_sortir(primask);
    return copie;
}

const char *can_bus_texte_lec(uint8_t lec)
{
    /*  LEC  signification                        cause typique sur le banc
     *   0   aucune erreur
     *   1   bourrage (stuff) : 6 bits identiques débits différents, pas de terminaison
     *   2   forme : champ fixe incorrect          débits différents
     *   3   ACK : personne n'a acquitté            carte seule, TX/RX inversés, SLNT flottant
     *   4   bit récessif : lu 0 au lieu de 1       court-circuit, transceiver
     *   5   bit dominant : lu 1 au lieu de 0       transceiver non alimenté
     *   6   CRC                                    bruit, débits proches mais différents
     *   7   valeur écrite par logiciel (inutilisé)                                     */
    static const char *const textes[8] =
    {
        "ok", "bourrage", "forme", "ACK", "bit rec.", "bit dom.", "CRC", "-"
    };
    return textes[lec & 0x07u];
}
