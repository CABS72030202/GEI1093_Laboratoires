/**
 * @file    ecu_affichage.c
 * @brief   Lignes de console de l'ECU (sans printf : règle 21.6).
 *
 * [FICHIER GÉNÉRÉ PAR CLAUDE (IA) — à relire, comprendre et valider]
 *
 * Exemple de rotation :
 *   ECU  t=42s ROULE causes 00 memo 00 | dem 10.0 lim 54.0 cpl 10.0 Nm act 1 | drv ok bms ok | manq 0 deb 0
 *   DRV  vsm 6 act 1 ver 0 | 4775 rpm | Idc 13.5 A Vdc 380.2 V | Tmod 41.0/41.2/40.9 mot 55.0 liq 30.0 | f 00000000/00000000
 *   BMS  I 13.4 A V 379.8 V SOC 85.5 % | DCL 200 A CCL 50 A | cell 3950-3990 mV | T 32/30 C | drap 00
 *   BUS  TEC 0 REC 0 LEC ok actif | rx 5400 dec 5400 dlc 0 id 0 | tx 1000 rej 0 fmax 1 perdu 0
 *   RTOS pile libre (mots) recep 150 cmd 210 aff 180 | tas min 2900 o | mutex rates 0   (version B)
 */
#include "ecu_affichage.h"
#include "ecu_commande.h"
#include "ecu_decodage.h"
#include "console.h"
#include "can_ids.h"

#define MS_PAR_SECONDE        1000u
#define SOC_VERS_DIXIEMES     5u     /* 0,5 % -> 0,1 % */
#define CHIFFRES_HEX_OCTET    2u
#define CHIFFRES_HEX_MOT      8u

/* Textes du code LEC (doublon volontaire de can_bus_texte_lec : ce module ne
 * doit pas dépendre du pilote, qui inclut le HAL). */
static const char *texte_lec(uint8_t lec)
{
    static const char *const textes[8] =
    {
        "ok", "bourrage", "forme", "ACK", "bit rec.", "bit dom.", "CRC", "-"
    };
    return textes[lec & 0x07u];
}

static void texte_present(uint8_t present)
{
    console_texte((present != 0u) ? "ok" : "PERDU");
}

static void ligne_ecu(const ImageBus *bus, const EtatCommande *cmd, const SanteEcu *sante)
{
    console_texte("ECU  t=");
    console_naturel(sante->t_ms / MS_PAR_SECONDE);
    console_texte("s ");
    console_texte(commande_nom_etat(cmd->etat));
    console_texte(" causes ");
    console_hex((uint32_t)cmd->causes, CHIFFRES_HEX_OCTET);
    console_texte(" memo ");
    console_hex((uint32_t)cmd->causes_memo, CHIFFRES_HEX_OCTET);
    console_texte(" | dem ");
    console_decimal1((int32_t)cmd->demande_dNm);
    console_texte(" lim ");
    console_decimal1((int32_t)cmd->limite_dNm);
    console_texte(" cpl ");
    console_decimal1((int32_t)cmd->couple_dNm);
    console_texte(" Nm act ");
    console_naturel((uint32_t)cmd->activation);
    console_texte(" | drv ");
    texte_present(decodage_present(bus, MSG_OND_ETATS, sante->t_ms, DELAI_PERTE_RAPIDE_MS));
    console_texte(" bms ");
    texte_present(decodage_present(bus, MSG_BMS_PACK, sante->t_ms, DELAI_PERTE_LENTE_MS));
    console_texte(" | manq ");
    console_naturel(sante->cycles_manques);
    console_texte(" deb ");
    console_naturel(sante->debordements_rx);
}

static void ligne_drive(const ImageBus *bus)
{
    const SignauxDrive *d = &bus->drive;

    console_texte("DRV  vsm ");
    console_naturel((uint32_t)d->etat_vsm);
    console_texte(" act ");
    console_naturel(((d->drapeaux_etat & ETAT_BIT_ACTIF) != 0u) ? 1u : 0u);
    console_texte(" ver ");
    console_naturel(((d->drapeaux_etat & ETAT_BIT_VERROU) != 0u) ? 1u : 0u);
    console_texte(" | ");
    console_entier((int32_t)d->vitesse_rpm);
    console_texte(" rpm | Idc ");
    console_decimal1((int32_t)d->courant_cc_dA);
    console_texte(" A Vdc ");
    console_decimal1((int32_t)d->tension_cc_dV);
    console_texte(" V | Tmod ");
    console_decimal1((int32_t)d->temp_module_a_dC);
    console_texte("/");
    console_decimal1((int32_t)d->temp_module_b_dC);
    console_texte("/");
    console_decimal1((int32_t)d->temp_module_c_dC);
    console_texte(" mot ");
    console_decimal1((int32_t)d->temp_moteur_dC);
    console_texte(" liq ");
    console_decimal1((int32_t)d->temp_liquide_dC);
    console_texte(" | f ");
    console_hex(d->fautes_post, CHIFFRES_HEX_MOT);
    console_texte("/");
    console_hex(d->fautes_run, CHIFFRES_HEX_MOT);
}

static void ligne_bms(const ImageBus *bus)
{
    const SignauxBms *b = &bus->bms;

    console_texte("BMS  I ");
    console_decimal1((int32_t)b->courant_dA);
    console_texte(" A V ");
    console_decimal1((int32_t)b->tension_dV);
    console_texte(" V SOC ");
    console_decimal1((int32_t)((uint32_t)b->soc_demi_pct * SOC_VERS_DIXIEMES));
    console_texte(" % | DCL ");
    console_naturel((uint32_t)b->dcl_A);
    console_texte(" A CCL ");
    console_naturel((uint32_t)b->ccl_A);
    console_texte(" A | cell ");
    console_naturel((uint32_t)b->cellule_min_mV);
    console_texte("-");
    console_naturel((uint32_t)b->cellule_max_mV);
    console_texte(" mV | T ");
    console_entier((int32_t)b->temp_max_C);
    console_texte("/");
    console_entier((int32_t)b->temp_moy_C);
    console_texte(" C | drap ");
    console_hex((uint32_t)b->drapeaux, CHIFFRES_HEX_OCTET);
}

static void ligne_rtos(const SanteEcu *s)
{
    console_texte("RTOS pile libre (mots) recep ");
    console_naturel(s->pile_reception);
    console_texte(" cmd ");
    console_naturel(s->pile_commande);
    console_texte(" aff ");
    console_naturel(s->pile_affichage);
    console_texte(" | tas min ");
    console_naturel(s->tas_min_octets);
    console_texte(" o | mutex rates ");
    console_naturel(s->echecs_mutex);
}

static void ligne_bus(const ImageBus *bus, const SanteEcu *s)
{
    console_texte("BUS  TEC ");
    console_naturel((uint32_t)s->can_tec);
    console_texte(" REC ");
    console_naturel((uint32_t)s->can_rec);
    console_texte(" LEC ");
    console_texte(texte_lec(s->can_lec));
    if (s->can_bus_off != 0u)
    {
        console_texte(" BUS-OFF");
    }
    else if (s->can_passif != 0u)
    {
        console_texte(" PASSIF");
    }
    else
    {
        console_texte(" actif");
    }
    console_texte(" | rx ");
    console_naturel(s->can_rx);
    console_texte(" dec ");
    console_naturel(bus->nb_decodees);
    console_texte(" dlc ");
    console_naturel(bus->nb_rejets_dlc);
    console_texte(" id ");
    console_naturel(bus->nb_rejets_id);
    console_texte(" | tx ");
    console_naturel(s->can_tx);
    console_texte(" rej ");
    console_naturel(s->can_rejets_tx);
    console_texte(" fmax ");
    console_naturel((uint32_t)s->can_file_max);
    console_texte(" perdu ");
    console_naturel(s->lignes_perdues);
}

uint8_t affichage_ligne(uint8_t page, const ImageBus *bus, const EtatCommande *cmd,
                        const SanteEcu *sante)
{
    uint8_t suivante;

    switch (page)
    {
        case AFFICHAGE_PAGE_ECU:
            ligne_ecu(bus, cmd, sante);
            break;
        case AFFICHAGE_PAGE_DRIVE:
            ligne_drive(bus);
            break;
        case AFFICHAGE_PAGE_BMS:
            ligne_bms(bus);
            break;
        case AFFICHAGE_PAGE_BUS:
            ligne_bus(bus, sante);
            break;
        case AFFICHAGE_PAGE_RTOS:
            ligne_rtos(sante);
            break;
        default:
            ligne_ecu(bus, cmd, sante);
            break;
    }
    (void)console_envoyer();

    suivante = (uint8_t)(page + 1u);
    if ((suivante >= AFFICHAGE_NB_PAGES) ||
        ((suivante == AFFICHAGE_PAGE_RTOS) && (sante->avec_rtos == 0u)))
    {
        suivante = AFFICHAGE_PAGE_ECU;
    }
    return suivante;
}
