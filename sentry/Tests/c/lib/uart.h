// define all the uart port addresses 

#define 	kl_start_reg 		0xC0003000
#define 	w_en_reg 		0xC0003008
#define 	w_addr_reg 		0xC0003010
#define 	TX_DATA_REG 		0xC0003018
#define 	PRESCALE_REG 		0xC0003020
#define 	TX_VALID_REG 		0xC0003028
#define 	RX_READY_REG 		0xC0003030
#define 	RXD_CTL_REG 		0xC0003038
#define 	puf_control_reg 	0xC0003040
#define 	fsm_data_out 		0xC0003048
#define 	fsm_tx_ready 		0xC0003050
#define 	fsm_rx_valid 		0xC0003058
#define 	done_wire 		0xC0003060
#define 	puf_out_wire1 		0xC0003068
#define 	puf_out_wire2 		0xC0003070
#define 	puf_out_wire3 		0xC0003078
#define 	puf_out_wire4 		0xC0003080
#define 	isunlocked_wire 	0xC0003088


// define write function

void accel_write (unsigned int data, unsigned int *addr)
{

	*addr = data;

} 


// define read function

unsigned int accel_read (unsigned int *addr)
{

	return *addr;

}

