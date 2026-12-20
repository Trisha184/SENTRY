#include <stdio.h>
#include <stdint.h>
#include "riscv_counters.h"
#include "uart.h"


int main (int argc, char *argv[])
{
	unsigned int received;	
	printf ("Starting test for uart \n");

	// load the keys

	// write into tx_data_reg 0th key
		
		accel_write ()

	// write into prescale_reg 0th key
		
		accel_write ()

	// write into tx_valid_reg 0th key

		accel_write ()

	// write into rx_ready_reg 0th key

		accel_write ()

	// write into rxd_ctl_reg 0th key

		accel_write ()

	// write 0 into w_addr_reg

		accel_write ()

	// toggle w_en_reg, first write 1 into w_en_reg , then write 0


	// write into tx_data_reg 1th key

	// write into prescale_reg 1th key

	// write into tx_valid_reg 1th key

	// write into rx_ready_reg 1th key

	// write into rxd_ctl_reg 1th key

	// write 1 into w_addr_reg

	// toggle w_en_reg, first write 1 into w_en_reg , then write 0
		


	// start the unlocking procedures


	// write 1 into kl_start_reg

	// for loop from 0 to 1000 do nothing


	// check the uart locked or unlocked

	received = accel_read ((unsigned int *) isunlocked_wire);
	printf ("value for unlocked: 0x%x \n", received);




    wait (20000);
    TEST_PASS
    return 0;
}
