/*
 * network.c - lwIP + GEM0 (RGMII) bring-up and the TCP performance server.
 *
 * This is the missing "network stack" piece: before this file, the lwIP
 * library was linked (lwip220) but never initialised, no netif was ever
 * added, the TCP performance listener (start_application()) was never called,
 * and the lwIP timer flags set by timer_callback() were never consumed.  The
 * Ethernet menu item only walked the MDIO/PHY and printed "lwIP: INFO".
 *
 * This module closes that gap:
 *   Network_Init()  - lwip_init(), add the GEM netif with a static IPv4
 *                     address, bring it up, then start the TCP perf server.
 *   Network_Poll()  - pump received frames into lwIP and drive the tcp timers
 *                     from the fast/slow timer flags set by the 50 ms
 *                     interrupt in platform.c.
 *
 * Address policy: the build defines BOARD_TEST_DIRECT_ETHERNET, so a fixed
 * 192.168.1.10/24 address is used (no DHCP).  The matching host side is
 * 192.168.1.100/24, no gateway; iperf against 192.168.1.10:5001.
 */

#include "xil_printf.h"
#include "xparameters.h"
#include "platform.h"
#include "platform_config.h"

#include "lwip/init.h"
#include "lwip/tcp.h"
#include "lwip/netif.h"
#include "lwip/ip.h"
#include "lwip/inet.h"
#include "netif/xadapter.h"

/* lwIP 2.x moved these out of tcp_impl.h (removed); declare them directly,
 * matching platform_zynq.c / platform_zynqmp.c. */
void tcp_fasttmr(void);
void tcp_slowtmr(void);

#include "network.h"

/* The netif control block is owned here and shared with tcp_perf_server.c. */
struct netif server_netif;

static unsigned char mac_ethernet_address[] = {
	0x00U, 0x0AU, 0x35U, 0x00U, 0x01U, 0x02U
};

static ip_addr_t ipaddr, netmask, gw;

/* set by timer_callback() in platform.c at 250 ms / 500 ms boundaries */
extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;

/* provided by tcp_perf_server.c (not in its public header) */
void start_application(void);
void print_app_header(void);

static int net_ready;

int Network_Init(void)
{
	struct netif *netif;

	/* Static IPv4 for the direct-cable test; no DHCP. */
	IP4_ADDR(&ipaddr,  192, 168,   1,  10);
	IP4_ADDR(&netmask, 255, 255, 255,   0);
	IP4_ADDR(&gw,      192, 168,   1,   1);

	lwip_init();

	netif = xemac_add(&server_netif, &ipaddr, &netmask, &gw,
			  mac_ethernet_address, PLATFORM_EMAC_BASEADDR);
	if (netif == NULL) {
		xil_printf("[net] xemac_add() failed\r\n");
		return -1;
	}

	netif_set_default(netif);
	netif_set_up(netif);

	/* The GEM/RGMII link comes up via the PHY once a cable is attached;
	 * advertise the static address and start the listener now. */
	start_application();
	net_ready = 1;

	xil_printf("[net] GEM0 up, IPv4 ");
	xil_printf("%s", inet_ntoa(ipaddr));
	xil_printf("/24 (static, direct ethernet)\r\n");
	print_app_header();

	return 0;
}

/*
 * Called continuously from the menu idle hook.  Feeds the receive path and
 * expires the lwIP timers so the TCP perf server actually transfers data.
 */
void Network_Poll(void)
{
	if (!net_ready) {
		return;
	}

	xemacif_input(&server_netif);

	if (TcpFastTmrFlag != 0) {
		TcpFastTmrFlag = 0;
		tcp_fasttmr();
	}
	if (TcpSlowTmrFlag != 0) {
		TcpSlowTmrFlag = 0;
		tcp_slowtmr();
	}
}

int Network_IsReady(void)
{
	return net_ready;
}
