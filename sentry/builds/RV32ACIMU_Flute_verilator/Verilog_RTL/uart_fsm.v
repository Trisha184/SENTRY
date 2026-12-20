module uart_fsm(clk, rst, data_in ,data_out, tx_ready ,tx_valid, rx_ready ,rx_valid,rxd,txd,prescale,

      UART_TX_DATA,UART_TX_VALID,UART_TX_READY_WIRE,UART_RX_DATA_WIRE,UART_RX_VALID_WIRE,UART_RX_READY,TX_BUSY_WIRE,RX_BUSY_WIRE,rx_overrun_error_WIRE,rx_frame_error_WIRE);

    output reg [7:0] UART_TX_DATA;
    output reg UART_TX_VALID;
    input UART_TX_READY_WIRE;
    input [7:0] UART_RX_DATA_WIRE;
    input UART_RX_VALID_WIRE;
    output reg UART_RX_READY;
    input TX_BUSY_WIRE;
    input RX_BUSY_WIRE;
    input rx_overrun_error_WIRE;
    input rx_frame_error_WIRE;
    

    
    input clk,rst;
    input [31:0] data_in;
    input rx_ready;
    input tx_valid;
    input [15:0] prescale ;
    input rxd;
    
    output reg [31:0] data_out;
    output txd;
    output reg tx_ready,rx_valid;
    
    reg [1:0] tx_current_state, rx_current_state;
    reg [7:0] tx_data_0,tx_data_1,tx_data_2,tx_data_3;//,UART_TX_DATA ;
    reg [2:0] tx_transact_number,rx_transact_number;
    
    reg [7:0] rx_data_0,rx_data_1,rx_data_2,rx_data_3;
    
    //reg UART_TX_VALID,UART_RX_READY ;
    
    
    wire UART_TX_READY_WIRE,UART_RX_VALID_WIRE,RX_BUSY_WIRE;
    
    //wire [7:0] UART_RX_DATA_WIRE ;
    
    localparam init = 0,
               transact = 1,
               finish = 2;
               
      //assign rxd = txd;
    
    //fsm for the UART TX 
    
    always@(posedge clk)
    begin
    
        if(rst)
        begin
            tx_current_state <= init ;
            tx_ready <= 0 ;
            tx_data_0 <= 0 ;
            tx_data_1 <= 0 ;
            tx_data_2 <= 0 ;
            tx_data_3 <= 0 ;
            tx_transact_number <= 0;
            UART_TX_DATA <= 0 ;
            UART_TX_VALID <= 0 ;
        end
        else
        begin
            case(tx_current_state)
                
                init :
                begin
                
                    tx_ready <= 1 ;
                    tx_transact_number <= 0;
                    UART_TX_VALID <= 0 ;
                    
                    if(tx_valid)
                    begin
                        
                        tx_current_state <= transact ;
                        tx_ready <= 0 ;
                        {tx_data_3,tx_data_2,tx_data_1,tx_data_0} <= data_in ;
                        
                        
                    end
                
                end
                
                transact :
                begin
                
                        if(UART_TX_READY_WIRE)
                        begin
                            if(tx_transact_number < 4)
                            begin
                                case(tx_transact_number)
                                    
                                    0 :
                                    begin
                                        UART_TX_DATA <= tx_data_0;
                                        UART_TX_VALID <= 1 ;
                                        
                                    end
                                    
                                    1 :
                                    begin
                                        UART_TX_DATA <= tx_data_1;
                                        UART_TX_VALID <= 1 ;
                                        
                                    end

                                    2 :
                                    begin
                                        UART_TX_DATA <= tx_data_2;
                                        UART_TX_VALID <= 1 ;
                                        
                                    end
                                    
                                    3 :
                                    begin
                                        UART_TX_DATA <= tx_data_3;
                                        UART_TX_VALID <= 1 ;
                                        
                                    end                                    
                                    
                                endcase
                                
                                if(UART_TX_READY_WIRE && UART_TX_VALID) //added this 
                                begin
                                    tx_transact_number <= tx_transact_number + 1;
                                end
                                
                            end
                            else
                            begin
                                UART_TX_VALID <= 0 ;
                                tx_current_state <= finish ;
                                
                            end
                        end
                        else
                        begin
                            UART_TX_VALID <= 0 ;
                        end
                
                end
                
                finish : 
                begin
                    tx_current_state <= init ;
                    UART_TX_VALID <= 0 ;
                end
            
            endcase
        end
    
    end
    
    
    //fsm for UART RX 
    
    always@(posedge clk)
    begin
    
        if(rst)
        begin
            rx_current_state <= init ;
            rx_transact_number <= 0 ;
            rx_valid <= 0 ;
            rx_data_0 <= 0 ;
            rx_data_1 <= 0 ;
            rx_data_2 <= 0 ;
            rx_data_3 <= 0 ;
            UART_RX_READY <= 0 ;
            data_out <= 0 ;
            
        end
        else
        begin
        
            case(rx_current_state) //rx_data_0,rx_data_1,rx_data_2,rx_data_3;
            
                init :
                begin
                   
                    rx_transact_number <= 0 ;
                    //rx_valid <= 0 ; //not completed
                    
                   
                    if(rx_ready)
                    begin
                        rx_current_state <= transact ;
                        UART_RX_READY <= 1 ;
                        rx_valid <= 0 ; 
                    end
                    else
                    begin
                        UART_RX_READY <= 0 ;
                    end
                               
                end
                
                transact :
                begin
                    
                    if(!RX_BUSY_WIRE)
                    begin
                        
                        if(rx_transact_number < 4)
                        begin
                                                   
                            if(UART_RX_VALID_WIRE)
                            begin
                            
                                if(UART_RX_VALID_WIRE && UART_RX_READY)
                                begin
                                rx_transact_number <= rx_transact_number + 1 ;
                                end
                                UART_RX_READY <= 1 ;
                                
                                if(UART_RX_VALID_WIRE) //added this if
                                begin
                                    case(rx_transact_number)
                                    
                                        0:
                                        begin
                                            rx_data_0 <= UART_RX_DATA_WIRE ;
                                        end
                                        
                                        1:
                                        begin
                                            rx_data_1 <= UART_RX_DATA_WIRE ;
                                        end
                                        
                                        2:
                                        begin
                                            rx_data_2 <= UART_RX_DATA_WIRE ;
                                        end
                                        
                                        3:
                                        begin
                                            rx_data_3 <= UART_RX_DATA_WIRE ;
                                        end                                                                                                            
                                    
                                    endcase
                                end //added this
                            end
//                            else //if(UART_RX_VALID_WIRE)
//                            begin
                            
//                                UART_RX_READY <= 1 ;
                                
//                            end
                            
                        end
                        else //if(rx_transact_number < 4)
                        begin
                            
                            rx_current_state <= finish ;
                            UART_RX_READY <= 0 ;
                            data_out <= {rx_data_3,rx_data_2,rx_data_1,rx_data_0};
                            rx_valid <= 0;
                            
                        end
                        
                    end
                    else // if(!RX_BUSY_WIRE)
                    begin
                        UART_RX_READY <= 0 ;
                    end
                
                end
                
                finish :
                begin
                
                    UART_RX_READY <= 0 ;
                    rx_valid <= 1;
                    rx_current_state <= init ;
                    
                end
            
            endcase
        
        end
    
    end
  
 
    
      //   uart base_uart_instance ( 	
	   //  .clk(clk), 
	   //  .rst(rst),
      //   .s_axis_tdata(UART_TX_DATA), //AHB input
      //   .s_axis_tvalid(UART_TX_VALID), //AHB input
      //   .s_axis_tready(UART_TX_READY_WIRE), //AHB output
      //   .m_axis_tdata(UART_RX_DATA_WIRE), //AHB output
      //   .m_axis_tvalid(UART_RX_VALID_WIRE), //AHB output
      //   .m_axis_tready(UART_RX_READY), //AHB input
      //   .rxd(rxd), //UART Interface
      //   .txd(txd), //UART Interface
      //   .tx_busy(TX_BUSY_WIRE), //Status
      //   .rx_busy(RX_BUSY_WIRE), //Status
      //   .rx_overrun_error(rx_overrun_error_WIRE), //Status
      //   .rx_frame_error(rx_frame_error_WIRE), //Status
      //   .prescale(prescale)); //Configuaration
        
endmodule



