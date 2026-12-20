module key_loader(clk,  
                  rst,
                  start,
                  done,
                  valid,
                  w_en, 
                  w_addr,
                  w_data,
                  k_data
    );

    //input-output ports declarations 

    input clk,rst,w_en,start;
    input [11 : 0] w_addr;
    input [26 : 0] w_data;
    output done,valid;
    output [26 : 0] k_data;


    //wire declarations

    wire [13 : 0] r_addr;
    reg w_en_temp,wipe_w_en ;
    reg [11 : 0] w_addr_temp ;
    reg [26 : 0] w_data_temp ; 
    wire [11 : 0]  wipe_addr;
    wire [26 : 0] wipe_data; 


    //ram code below

    reg [26 : 0] ram [0:52];

    reg [26 : 0] r_data;

    always@(*)
    begin
        if(done)
        begin
            w_en_temp = wipe_w_en;
            w_addr_temp = wipe_addr;
            w_data_temp = wipe_data ;   
        end
        else
        begin
            w_en_temp = w_en;
            w_addr_temp = w_addr;
            w_data_temp = w_data ;            
        end     
    end    

    always @ (posedge clk)
    begin

        if(w_en_temp)
        begin

            ram[w_addr_temp] <= w_data_temp;

        end

        if(r_addr < 53)
        begin
            r_data <= ram[r_addr];
        end
        else
        begin
            r_data <= 0 ;
        end    

    end

    reg [13 : 0] addr_counter, wipe_addr_counter;

    reg done,valid;
    
    //Key loader control path 

    assign k_data = r_data ;
    assign r_addr = addr_counter ;

    always @ (posedge clk)
    begin
        if(rst)
        begin
            addr_counter <= 0 ;
            done <= 0;
            valid <= 0;
        end
        else
        begin

            if(start && !done)
            begin

                addr_counter <= addr_counter + 1 ;
                if(addr_counter < 53)
                begin

                    valid <= 1 ;

                end
                else
                begin

                    valid <= 0 ;

                end 

                if(addr_counter == 53)
                begin

                    done <= 1 ;

                end
                else
                begin

                    done <= 0 ;

                end

            end
            else
            begin

                valid <= 0 ;

            end

        end

    end 

    // Storage buffer clearing fsm below

    always @(posedge clk) 
    begin
        if(rst)
        begin
            wipe_addr_counter <= 0 ;
            wipe_w_en <= 0 ;
        end 
        else
        begin
            if(done)
            begin
                if(wipe_addr_counter < 53)
                begin
                    wipe_addr_counter <= wipe_addr_counter + 1 ;
                    wipe_w_en <= 1 ;
                end
                else
                begin
                    wipe_w_en <= 0 ;
                end
            end
        end   
    end

    assign wipe_addr = wipe_addr_counter ;
    assign wipe_data = 0 ; 


endmodule
