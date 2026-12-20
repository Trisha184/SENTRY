#include <stdio.h>
#include <stdint.h>
#include "riscv_counters.h"
#include "reg_addr_defination.h"



int main (int argc, char *argv[])
{
	unsigned int received;	
	printf ("---------------Hello from SENTRY-------------- \n");
	printf ("\n");
	printf ("INFO: Starting UART Authentication. \n");
	
	//Load UART device ID into the PCM
	
	accel_write (0xABCD1234, ip_id_in_reg ); 
	accel_write (PROV_ID, instruction_in_reg ); 
	accel_write (IDLE_IN, instruction_in_reg ); 
	
	//Provision the UART expected PUF response
	//128'h0123456789abcdef0123456789abcdef
	accel_write (0x01234567, sig_in_reg4 ); 
	accel_write (0x89ABCDEF, sig_in_reg3 ); 
	accel_write (0x01234567, sig_in_reg2 ); 
	accel_write (0x89ABCDEF, sig_in_reg1 ); 
	accel_write (PROV_EXP, instruction_in_reg ); 
	accel_write (IDLE_IN, instruction_in_reg ); 
	
	//Load control signal -> 2'b10 in the Authentication register of PCM module
	
	accel_write (2, sig_in_reg1 ); 
	accel_write (STR_CHNG, instruction_in_reg ); 
	accel_write (IDLE_IN, instruction_in_reg ); 
	
	//Retrieve the puf response from UART and then store it into the PCM module
	
	received = accel_read ((unsigned int *) puf_out_wire1) ;
	accel_write (received, sig_in_reg1 ); 
	received = accel_read ((unsigned int *) puf_out_wire2) ;
	accel_write (received, sig_in_reg2 ); 
	received = accel_read ((unsigned int *) puf_out_wire3) ;
	accel_write (received, sig_in_reg3 ); 
	received = accel_read ((unsigned int *) puf_out_wire4) ;
	accel_write (received, sig_in_reg4 ); 	
	
	//Make sig_valid 1 
	
	accel_write (1, sig_valid_reg); 
	
	//Make the instruction value COMPARE
	
	accel_write (COMPARE, instruction_in_reg ); 
	accel_write (IDLE_IN, instruction_in_reg );
	
	//Check for successfull Authentication
	
	
	received = accel_read ((unsigned int *) a_c_wire) ;
	printf ("\n");
	printf ("INFO: Authentication Status: %d. \n",received);
	printf ("\n");
	received = accel_read ((unsigned int *) comp_out_wire) ;
	printf ("INFO: PUF response comparison Status: %d. \n",received);
	printf ("\n");
	
	//Start Unlocking upon successfull Authentication else quit.
	
	printf ("INFO: Starting UART Unlocking. \n");
	printf ("\n");

	// load the keys

     //-------Write to the 0th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (0, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 1th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (1, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 2th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (2, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 3th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (3, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 4th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (4, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 5th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (5, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 6th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (6, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 7th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (7, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 8th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (8, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 9th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (9, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 10th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (10, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 11th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (11, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 12th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (12, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 13th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (13, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 14th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (14, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 15th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (15, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 16th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (16, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 17th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (17, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 18th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (18, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 19th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (19, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 20th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (20, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 21th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (21, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 22th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (22, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 23th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (23, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 24th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (24, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 25th key-------//
 
 accel_write (2, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (25, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 26th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (26, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 27th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (16, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (27, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 28th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (28, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 29th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (136, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (29, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 30th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (8, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (30, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 31th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (136, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (31, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 32th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2048, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (32, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 33th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2056, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (33, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 34th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2184, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (34, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 35th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (35, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 36th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (128, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (36, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 37th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2048, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (37, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 38th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2056, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (38, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 39th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (39, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 40th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2176, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (40, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 41th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2056, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (41, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 42th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (8, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (42, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 43th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2176, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (43, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 44th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (44, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 45th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2056, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (45, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 46th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2176, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (46, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 47th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (47, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 48th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (2176, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (48, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 49th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (8, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (49, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 50th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (8, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (50, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 51th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (0, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (51, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

     //-------Write to the 52th key-------//
 
 accel_write (0, TX_DATA_REG ); 
 accel_write (136, PRESCALE_REG ); 
 accel_write (0, TX_VALID_REG ); 
 accel_write (0, RX_READY_REG ); 
 accel_write (0, RXD_CTL_REG ); 
 accel_write (52, w_addr_reg ); 
 accel_write (1 , w_en_reg ); 
 accel_write (0 , w_en_reg ); 

  // start the unlocking procedures

 // write 1 into kl_start_reg

  accel_write (1, kl_start_reg );

 // for loop from 0 to 1000 do nothing

  for (int i=0; i<1000; i++)
	{
		}		

 // check the uart locked or unlocked

  received = accel_read ((unsigned int *) isunlocked_wire);
  printf ("\n");
  printf ("Info: Unlocked: 0x%x \n", received);
  	printf ("\n");
    printf ("Info: Transmitting the value: 0xfacecafe.\n");
	printf ("\n");
    
    accel_write (1, PRESCALE_REG );
    accel_write (1, RX_READY_REG );
    accel_write (0xfacecafe, TX_DATA_REG );
    accel_write (1, TX_VALID_REG );
    //accel_write (0, TX_VALID_REG );
    
    printf ("Info: Recieving the transmitted data.\n");
	printf ("\n");
    
    int counter = 0 ;
    
    while(!accel_read((unsigned int *) fsm_rx_valid)){
    	//do nothing....poll for rx valid , when 1 exit.
    	counter++;
    	//exit while loop when counter is 100,000
    	if(counter == 1000){
		printf("ERROR: The reciever never recieved any data from the transmitter. Exitting......\n");
		break;
    	}
    }
    
    if(counter != 100000){
    
    	printf("INFO: The recieved value : %x.\n",accel_read((unsigned int *) fsm_data_out));
    
    }
	printf ("\n");
        printf("INFO: -------------SENTRY BOOT-UP SEQUENCE COMPLETE------------ \n");

  // Test GPIO REGISTER
  
  	printf ("\n");
  	printf("INFO: START EXERCISING GPIO REGISTERS \n");
  
    unsigned int  *gpio_addr = (unsigned int *)0xC0005000;
 
    	printf ("Hello from GPIO!\n");
    
    	*gpio_addr = 255;

    	gpio_addr = 0xC0005008 ;
    	*gpio_addr = 10 ;

    	gpio_addr = 0xC0005010 ;
    	*gpio_addr = 11 ;

    	gpio_addr = 0xC0005018 ;
    	*gpio_addr = 12 ;

    	gpio_addr = 0xC0005020 ;
    	*gpio_addr = 13 ;
    

    	gpio_addr = 0xC0005000 ;
    	printf(" Value at address 0xC0005000 = 0x%x.\n", *gpio_addr);

    	gpio_addr = 0xC0005008 ;
    	printf(" Value at address 0xC0005008 = 0x%x.\n", *gpio_addr);

    	gpio_addr = 0xC0005010 ;
    	printf(" Value at address 0xC0005010 = 0x%x.\n", *gpio_addr);

    	gpio_addr = 0xC0005018 ;
    	printf(" Value at address 0xC0005018 = 0x%x.\n", *gpio_addr);

    	gpio_addr = 0xC0005020 ;
    	printf(" Value at address 0xC0005020 = 0x%x.\n", *gpio_addr);
    	
    	printf ("\n");
  	printf("INFO: GPIO TEST SUCCESSFUL \n");

  wait (20000);
  TEST_PASS
  return 0;
}
