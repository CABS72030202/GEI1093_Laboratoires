/*
 * GEI-1093 - Projet de session - Partie 3 (Acquisition et Ethernet)
 * Application ARM Cortex-R5 #0 (psu_cortexr5_0) : FreeRTOS + lwIP
 *
 * Initialise la pile lwIP (IP statique 192.168.1.10) et demarre
 * le serveur UDP temps reel (echo.c).
 * Note : le DMA de l'exemple du cours (transfertDMA.c) est desactive car
 * les echanges temps reel passent par la memoire partagee OCM (sync_shared.h).
 */

#include <stdio.h>
#include "xparameters.h"
#include "xil_io.h"
#include "netif/xadapter.h"
#include "netif/xemacpsif.h"
#include "platform_config.h"
#include "xil_printf.h"

#if LWIP_IPV6==1
#include "lwip/ip.h"
#else
#if LWIP_DHCP==1
#include "lwip/dhcp.h"
#endif
#endif

#ifdef XPS_BOARD_ZCU102
#ifdef XPAR_XIICPS_0_DEVICE_ID
int IicPhyReset(void);
#endif
#endif

int main_thread(void);
void print_echo_app_header(void);
void echo_application_thread(void *p);

void lwip_init(void);

#if LWIP_IPV6==0
#if LWIP_DHCP==1
extern volatile int dhcp_timoutcntr;
err_t dhcp_start(struct netif *netif);
#endif
#endif

#define THREAD_STACKSIZE     1024
#define UDP_THREAD_STACKSIZE 2048

static struct netif server_netif;
struct netif *echo_netif;
extern enum ethernet_link_status eth_link_status;
extern u32_t phyaddrforemac;

/* Force la negociation 100 Mbps Full Duplex sur le PHY Microchip KSZ9131RNXC
 * sans soft-reset (0x8000). En effet, configure_IEEE_phy_speed() de lwIP
 * effectue un reset logiciel apres avoir desactive le 1000M dans Reg 9, ce qui
 * reactive 1000M par strap materiel sur le KSZ9131 et cree un desaccord avec
 * le GEM2 configure a 100 Mbps (CONFIG_LINKSPEED100). */
static void configure_phy_100m_fd(struct netif *netif)
{
	struct xemac_s *xemac = (struct xemac_s *)(netif->state);
	xemacpsif_s *xemacs = (xemacpsif_s *)(xemac->state);
	XEmacPs *xemacp = &xemacs->emacps;
	u32 phy_addr = phyaddrforemac;
	u16 id1 = 0U, reg4 = 0U, reg9 = 0U, bmsr = 0U, r31 = 0U;

	XEmacPs_PhyRead(xemacp, phy_addr, 2U, &id1);
	if (id1 == 0x0022U) {
		XEmacPs_PhyRead(xemacp, phy_addr, 9U, &reg9);
		reg9 &= (u16)(~0x0300U); /* Desactiver l'annonce 1000M FD/HD */
		XEmacPs_PhyWrite(xemacp, phy_addr, 9U, reg9);

		XEmacPs_PhyRead(xemacp, phy_addr, 4U, &reg4);
		reg4 &= (u16)(~0x0060U); /* Desactiver l'annonce 10M */
		reg4 |= 0x0180U;         /* Annoncer 100M FD + 100M HD (garde Pause/selector) */
		XEmacPs_PhyWrite(xemacp, phy_addr, 4U, reg4);

		/* Activer les delais internes RGMII du KSZ9131 (MMD 2, reg. 76 = RXC DLL,
		 * reg. 77 = TXC DLL, bit 12 = 0). Au demarrage, le TXC DLL est contourne
		 * (0x16D1) : les trames emises par la carte arrivent alors corrompues au PC
		 * (la carte recoit les requetes ARP mais le PC ne recoit aucune reponse). */
		for (u16 reg = 76U; reg <= 77U; reg++) {
			u16 dll = 0U;
			XEmacPs_PhyWrite(xemacp, phy_addr, 13U, 0x0002U);
			XEmacPs_PhyWrite(xemacp, phy_addr, 14U, reg);
			XEmacPs_PhyWrite(xemacp, phy_addr, 13U, 0x4002U);
			XEmacPs_PhyRead(xemacp, phy_addr, 14U, &dll);
			XEmacPs_PhyWrite(xemacp, phy_addr, 13U, 0x0002U);
			XEmacPs_PhyWrite(xemacp, phy_addr, 14U, reg);
			XEmacPs_PhyWrite(xemacp, phy_addr, 13U, 0x4002U);
			XEmacPs_PhyWrite(xemacp, phy_addr, 14U, (u16)(dll & (u16)(~0x1000U)));
		}

		/* Relancer l'auto-negociation SANS soft-reset (0x8000) */
		XEmacPs_PhyWrite(xemacp, phy_addr, 0U, 0x1200U);
	}

	for (int i = 0; i < 50; i++) {
		vTaskDelay(10); /* 100 ms (tick = 10 ms a 100 Hz) */
		XEmacPs_PhyRead(xemacp, phy_addr, 1U, &bmsr);
		XEmacPs_PhyRead(xemacp, phy_addr, 1U, &bmsr);
		if ((bmsr & 0x0024U) == 0x0024U) { /* Link UP + Auto-Neg complete */
			break;
		}
	}

	XEmacPs_PhyRead(xemacp, phy_addr, 31U, &r31);
	xil_printf("[PHY] addr=%lu BMSR=0x%04x (%s) R31=0x%04x (%s, %s)\r\n",
	           (unsigned long)phy_addr, bmsr, (bmsr & 0x0004U) ? "Link UP" : "Link DOWN",
	           r31,
	           (r31 & 0x0040U) ? "1000M" : ((r31 & 0x0020U) ? "100M" : "10M"),
	           (r31 & 0x0008U) ? "Full Duplex" : "Half Duplex");
}

#if LWIP_IPV6==1
void print_ip6(char *msg, ip_addr_t *ip)
{
	print(msg);
	xil_printf(" %x:%x:%x:%x:%x:%x:%x:%x\n\r",
			IP6_ADDR_BLOCK1(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK2(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK3(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK4(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK5(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK6(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK7(&ip->u_addr.ip6),
			IP6_ADDR_BLOCK8(&ip->u_addr.ip6));
}
#else
void print_ip(char *msg, ip_addr_t *ip)
{
	xil_printf(msg);
	xil_printf("%d.%d.%d.%d\n\r", ip4_addr1(ip), ip4_addr2(ip),
			ip4_addr3(ip), ip4_addr4(ip));
}

void print_ip_settings(ip_addr_t *ip, ip_addr_t *mask, ip_addr_t *gw)
{
	print_ip("Board IP: ", ip);
	print_ip("Netmask : ", mask);
	print_ip("Gateway : ", gw);
}
#endif

int main(void)
{
	sys_thread_new("main_thrd", (void(*)(void*))main_thread, 0,
	               THREAD_STACKSIZE,
	               DEFAULT_THREAD_PRIO);
	vTaskStartScheduler();
	while (1) { }
	return 0;
}

void network_thread(void *p)
{
	(void)p;
	struct netif *netif;
	unsigned char mac_ethernet_address[] = { 0x00, 0x0a, 0x35, 0x00, 0x01, 0x02 };
#if LWIP_IPV6==0
	ip_addr_t ipaddr, netmask, gw;
#if LWIP_DHCP==1
	int mscnt = 0;
#endif
#endif

	netif = &server_netif;

	xil_printf("\r\n\r\n");
	xil_printf("----- GEI-1093 Partie 3 : Acquisition & Serveur UDP (R5 #0) -----\r\n");

#if LWIP_IPV6==0
#if LWIP_DHCP==0
	IP4_ADDR(&ipaddr,  192, 168, 1, 10);
	IP4_ADDR(&netmask, 255, 255, 255,  0);
	IP4_ADDR(&gw,      192, 168, 1, 1);
	print_ip_settings(&ipaddr, &netmask, &gw);
#else
	ipaddr.addr = 0;
	gw.addr = 0;
	netmask.addr = 0;
#endif

	if (!xemac_add(netif, &ipaddr, &netmask, &gw, mac_ethernet_address, PLATFORM_EMAC_BASEADDR)) {
		xil_printf("ERREUR : ajout de l'interface reseau echoue\r\n");
		return;
	}
#else
	if (!xemac_add(netif, NULL, NULL, NULL, mac_ethernet_address, PLATFORM_EMAC_BASEADDR)) {
		xil_printf("ERREUR : ajout de l'interface reseau echoue\r\n");
		return;
	}
	netif->ip6_autoconfig_enabled = 1;
	netif_create_ip6_linklocal_address(netif, 1);
	netif_ip6_addr_set_state(netif, 0, IP6_ADDR_VALID);
	print_ip6("\n\rBoard IPv6 address ", &netif->ip6_addr[0].u_addr.ip6);
#endif

	netif_set_default(netif);
	netif_set_up(netif);
	netif_set_link_up(netif);
	/* Contournement bug Xilinx lwIP (CONFIG_LINKSPEED100) : eth_link_detect()
	 * rappelle phy_setup_emacps() -> configure_IEEE_phy_speed() qui reinitialise
	 * le PHY (IEEE_CTRL_RESET_MASK) en boucle infinie Link down / Link up. */
	eth_link_status = ETH_LINK_UNDEFINED;
	configure_phy_100m_fd(netif);

	sys_thread_new("xemacif_input_thread", (void(*)(void*))xemacif_input_thread, netif,
	               THREAD_STACKSIZE,
	               DEFAULT_THREAD_PRIO);

#if LWIP_IPV6==0
#if LWIP_DHCP==1
	dhcp_start(netif);
	while (1) {
		vTaskDelay(DHCP_FINE_TIMER_MSECS / portTICK_RATE_MS);
		dhcp_fine_tmr();
		mscnt += DHCP_FINE_TIMER_MSECS;
		if (mscnt >= DHCP_COARSE_TIMER_SECS * 1000) {
			dhcp_coarse_tmr();
			mscnt = 0;
		}
	}
#else
	xil_printf("\r\n");
	xil_printf("%20s %6s %s\r\n", "Server", "Port", "Connect With..");
	xil_printf("%20s %6s %s\r\n", "--------------------", "------", "--------------------");

	print_echo_app_header();
	xil_printf("\r\n");
	sys_thread_new("udp_srv", echo_application_thread, 0,
	               UDP_THREAD_STACKSIZE,
	               DEFAULT_THREAD_PRIO);
	vTaskDelete(NULL);
#endif
#else
	print_echo_app_header();
	xil_printf("\r\n");
	sys_thread_new("udp_srv", echo_application_thread, 0,
	               UDP_THREAD_STACKSIZE,
	               DEFAULT_THREAD_PRIO);
	vTaskDelete(NULL);
#endif
}

int main_thread(void)
{
#if LWIP_DHCP==1
	int mscnt = 0;
#endif

#ifdef XPS_BOARD_ZCU102
	IicPhyReset();
#endif

	/* Initialiser lwIP avant toute creation de thread reseau */
	lwip_init();

	sys_thread_new("NW_THRD", network_thread, NULL,
	               THREAD_STACKSIZE,
	               DEFAULT_THREAD_PRIO);

#if LWIP_IPV6==0
#if LWIP_DHCP==1
	while (1) {
		vTaskDelay(DHCP_FINE_TIMER_MSECS / portTICK_RATE_MS);
		if (server_netif.ip_addr.addr) {
			xil_printf("DHCP request success\r\n");
			print_ip_settings(&(server_netif.ip_addr), &(server_netif.netmask), &(server_netif.gw));
			print_echo_app_header();
			xil_printf("\r\n");
			sys_thread_new("udp_srv", echo_application_thread, 0,
			               UDP_THREAD_STACKSIZE,
			               DEFAULT_THREAD_PRIO);
			break;
		}
		mscnt += DHCP_FINE_TIMER_MSECS;
		if (mscnt >= DHCP_COARSE_TIMER_SECS * 2000) {
			xil_printf("ERROR: DHCP request timed out\r\n");
			xil_printf("Configuring default IP of 192.168.1.10\r\n");
			IP4_ADDR(&(server_netif.ip_addr),  192, 168, 1, 10);
			IP4_ADDR(&(server_netif.netmask), 255, 255, 255,  0);
			IP4_ADDR(&(server_netif.gw),  192, 168, 1, 1);
			print_ip_settings(&(server_netif.ip_addr), &(server_netif.netmask), &(server_netif.gw));
			xil_printf("\r\n");
			xil_printf("%20s %6s %s\r\n", "Server", "Port", "Connect With..");
			xil_printf("%20s %6s %s\r\n", "--------------------", "------", "--------------------");
			print_echo_app_header();
			xil_printf("\r\n");
			sys_thread_new("udp_srv", echo_application_thread, 0,
			               UDP_THREAD_STACKSIZE,
			               DEFAULT_THREAD_PRIO);
			break;
		}
	}
#endif
#endif
	vTaskDelete(NULL);
	return 0;
}
