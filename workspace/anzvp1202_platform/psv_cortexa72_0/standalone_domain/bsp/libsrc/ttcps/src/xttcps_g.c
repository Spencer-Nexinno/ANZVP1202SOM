#include "xttcps.h"

XTtcPs_Config XTtcPs_ConfigTable[] __attribute__ ((section (".drvcfg_sec"))) = {

	{
		"cdns,ttc", /* compatible */
		0xff0e0000, /* reg */
		0x8f0cba9, /* xlnx,clock-freq */
		{0x4025}, /* interrupts */
		0xf9000000 /* interrupt-parent */
	},
	{
		"cdns,ttc", /* compatible */
		0xff0e0004, /* reg */
		0x8f0cba9, /* xlnx,clock-freq */
		{0x4026}, /* interrupts */
		0xf9000000 /* interrupt-parent */
	},
	{
		"cdns,ttc", /* compatible */
		0xff0e0008, /* reg */
		0x8f0cba9, /* xlnx,clock-freq */
		{0x4027}, /* interrupts */
		0xf9000000 /* interrupt-parent */
	},
	 {
		 NULL
	}
};