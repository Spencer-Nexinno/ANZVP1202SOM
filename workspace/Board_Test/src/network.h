/*
 * network.h - lwIP + GEM0 network bring-up and poll interface.
 *
 * Network_Init() must be called once from main() after the timer interrupt is
 * running (init_platform()); Network_Poll() must be called repeatedly from the
 * menu idle hook so the TCP performance server makes progress.
 */

#ifndef NETWORK_H
#define NETWORK_H

int Network_Init(void);
void Network_Poll(void);
int Network_IsReady(void);

#endif /* NETWORK_H */
