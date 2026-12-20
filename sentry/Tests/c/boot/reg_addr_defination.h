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


//define the PCM port addresses

#define 	sig_valid_reg 		0xC0004000
#define 	ip_id_in_reg 		0xC0004008
#define 	instruction_in_reg 	0xC0004010
#define 	sig_in_reg1 		0xC0004018
#define 	sig_in_reg2 		0xC0004020
#define 	sig_in_reg3 		0xC0004028
#define 	sig_in_reg4 		0xC0004030
#define 	comp_out_wire 		0xC0004038
#define 	s_c_wire 		0xC0004040
#define 	a_c_wire 		0xC0004048
#define 	control_out_wire 	0xC0004050
#define 	status_wire 		0xC0004058

//define the PCM instructions and status defines

#define 	IDLE_IN	    	0
#define 	GEN_CHNG	1
#define 	COMPARE	    	2
#define 	PROV_ID	    	3
#define 	PROV_EXP	4
#define 	STR_CHNG	5

#define		IDLE			0
#define		COMP_NOT_VALID		1
#define		IP_ID_NOT_FOUND		2
#define		IP_PRESENT		3
#define		CHNG_NOT_VALID		4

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

