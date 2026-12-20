

module uart_top (clk,
                rst,
	            kl_start,
	            w_en,
	            w_addr,
	            w_data,
	            out,
				done,
				TXD,
				RXD,


	WSI,
	WRSTN,
	SelectWIR,
	ShiftWR,
	CaptureWR, puf_control,puf_out,
	WSO, isUnlocked); 

	//IEEE P1500 SIGNALS
	input   		WSI;
	input			WRSTN;
	input			SelectWIR;
	input			ShiftWR;
	input			CaptureWR;
	output			WSO;
	output			isUnlocked;
	
	//OTHER SIGNALS 
	output 			done;
	input           clk; 
    input           rst; 
    input           kl_start;
	input 			w_en;
    input  [11:0]   w_addr;
    input  [50:0]   w_data;
    output [33:0]  out;
	
	input puf_control ;
output [ 127:0] puf_out ;

	//INTERFACE SIGNALS 

	input RXD;
	output TXD;
	

	reg  rst1;
	wire valid;	

	//wire obfus_vector_output;	
	
	reg  [50:0]  temp;
	wire [50:0] k_data,uart_fsm_data ;
	
	wire fsm_tx_ready,fsm_rx_valid;
	reg fsm_tx_valid,fsm_rx_ready;
	wire UART_TX_READY_WIRE,UART_RX_VALID_WIRE,TX_BUSY_WIRE,RX_BUSY_WIRE,rx_overrun_error_WIRE,rx_frame_error_WIRE;
	wire [7:0] UART_RX_DATA_WIRE;
	reg [15:0] fsm_prescale;
	wire [31:0] fsm_data_out;
	reg [31:0] fsm_data_in;
	
	always@(*)
	 begin
	 
	    if(done)
	    begin
		 	rst1 = 1'b0;
		 	temp = uart_fsm_data;

		    fsm_data_in  = w_data[50:19];
		    //fsm_data_out = out[31:0];
		    //fsm_tx_ready = out[32];
		    fsm_tx_valid = w_data[2];
		    fsm_rx_ready = w_data[1];
		    //fsm_rx_valid = out[33];
		    fsm_prescale = w_data[18:3];

	    end
	    else
	    begin
		 	rst1 = ~valid;
			temp = k_data ;

		    fsm_data_in = 0 ;
		    //fsm_data_out = 0 ;
		    //fsm_tx_ready = 0 ;
		    fsm_tx_valid = 0 ;
		    fsm_rx_ready = 0 ;
		    //fsm_rx_valid = 0 ;
		    fsm_prescale = 0 ;

	    end
	
	 end
	 
	assign 	out[31:0] = fsm_data_out;
	assign	out[32] = fsm_tx_ready;
	assign out[33] = fsm_rx_valid;
	assign puf_out = 128'h0123456789abcdef0123456789abcdef;

    //w_data packaging   : TX_DATA,PRESCALE,TX_VALID,RX_READY,RXD_CTL -> 50:19,18:3,2,1,0
	 assign uart_fsm_data[18:3] = w_data[18:3];
	 assign uart_fsm_data[0] =  RXD ;
	
	// assign aes_in = done ? w_data : k_data;


	key_loader kl_instance (.clk(clk), 
					 		.rst(rst), 
					 		.start(kl_start), 
					 		.done(done), 
					 		.valid(valid), 
					 		.w_en(w_en), 
					 		.w_addr(w_addr), 
					 		.w_data(w_data), 
					 		.k_data(k_data));

	uart_fsm uart_fsm_instance(.clk(clk) ,
							   .rst(rst) ,
							   .data_in(fsm_data_in) ,
							   .data_out(fsm_data_out) ,
							   .tx_ready(fsm_tx_ready) ,  
							   .tx_valid(fsm_tx_valid) ,
							   .rx_ready(fsm_rx_ready) ,
							   .rx_valid(fsm_rx_valid) ,
							   .prescale(fsm_prescale) , 
							   .rxd(RXD),
							   .txd(TXD),

      						   	   .UART_TX_DATA(uart_fsm_data[26:19]),
							   .UART_TX_VALID(uart_fsm_data[2]),
							   .UART_TX_READY_WIRE(UART_TX_READY_WIRE),       
							   .UART_RX_DATA_WIRE(UART_RX_DATA_WIRE),
							   .UART_RX_VALID_WIRE(UART_RX_VALID_WIRE),
							   .UART_RX_READY(uart_fsm_data[1]),
							   .TX_BUSY_WIRE(TX_BUSY_WIRE),
							   .RX_BUSY_WIRE(RX_BUSY_WIRE),
							   .rx_overrun_error_WIRE(rx_overrun_error_WIRE),
							   .rx_frame_error_WIRE(rx_frame_error_WIRE));
							   
							 
	uart_tw uart_tw_instance ( 	
	    .clk(clk), 
	    .rst(rst1),
        .s_axis_tdata(temp[26:19]), //AHB input
        .s_axis_tvalid(temp[2]), //AHB input
        .s_axis_tready(UART_TX_READY_WIRE), //AHB output
        .m_axis_tdata(UART_RX_DATA_WIRE), //AHB output
        .m_axis_tvalid(UART_RX_VALID_WIRE), //AHB output
        .m_axis_tready(temp[1]), //AHB input
        .rxd(temp[0]), //UART Interface
        .txd(TXD), //UART Interface
        .tx_busy(TX_BUSY_WIRE), //Status
        .rx_busy(RX_BUSY_WIRE), //Status
        .rx_overrun_error(rx_overrun_error_WIRE), //Status
        .rx_frame_error(rx_frame_error_WIRE), //Status
        .prescale(temp[18:3]),
		.puf_control(puf_control),
		.puf_out(puf_out),
		.WSI(WSI),
		.WRSTN(WRSTN),
		.SelectWIR(SelectWIR),
		.ShiftWR(ShiftWR),
		.CaptureWR(CaptureWR),
		.WSO(WSO),
		.isUnlocked(isUnlocked)); //Configuaration


endmodule 

