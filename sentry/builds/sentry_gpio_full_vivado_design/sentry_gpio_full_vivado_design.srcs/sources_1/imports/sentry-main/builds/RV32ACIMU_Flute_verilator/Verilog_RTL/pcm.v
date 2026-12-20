module pcm (clk,
			rst,
            sig_in,
            sig_valid,
            IP_ID_in,
            Instruction_in,
			control_out,
			status,
			comp_out,
            S_c,
            A_c
    );


	//INSTRUCTIONS
	`define	IDLE_IN	    3'd0
	`define	GEN_CHNG	3'd1
	`define	COMPARE	    3'd2
	`define	PROV_ID	    3'd3
	`define	PROV_EXP	3'd4
	`define	STR_CHNG	3'd5

	//STATUS 
	`define	IDLE	32'd0
	`define	COMP_NOT_VALID	32'd1
	`define	IP_ID_NOT_FOUND	32'd2
	`define	IP_PRESENT	32'd3
	`define	CHNG_NOT_VALID	32'd4

	
	`define IP_COUNT 6'd4 //max number of IP's in the systems. Also determined max number of IP addresses and comparisons that can be done. 
							//Used to set size of PUF sig input registers

    parameter data_width = 32;
    parameter addr_width = 32;
    parameter puf_sig_length = 128;
	parameter valid_byte_offset = 16;
	parameter parity_bits_width = 48;
	
    //i/o ports
    input clk, rst;
    input [puf_sig_length-1 : 0] sig_in;
    input [data_width-1 : 0] IP_ID_in;
	input [2:0] Instruction_in;
	input sig_valid;
	reg [31 : 0] Instruction_reg;
	
    output reg [data_width-1 : 0] control_out ;
	output reg [data_width-1 : 0] status ;
    
    output reg comp_out ;
    output reg S_c ; //storage complete
	output reg A_c ; //authentication complete
	
	reg [puf_sig_length+valid_byte_offset-1 : 0] expected_sig [0:`IP_COUNT-1]; // reg [ X] [Y] expected_sig ---> memory element
	reg [data_width+valid_byte_offset-1 : 0] control_sig [0:`IP_COUNT-1];
	reg [data_width+valid_byte_offset-1 : 0] IP_ID [0:`IP_COUNT-1];
	reg [parity_bits_width-1: 0] expected_parity_bits [0:`IP_COUNT-1];
	
	wire [puf_sig_length-1 : 0] expected_sig_data [0:`IP_COUNT-1];
	wire [valid_byte_offset-1 : 0] expected_sig_valid [0:`IP_COUNT-1];
	
	wire [data_width-1 : 0] control_sig_data [0:`IP_COUNT-1];
	wire [valid_byte_offset-1 : 0] control_sig_valid [0:`IP_COUNT-1];
	
	wire [data_width-1 : 0] IP_ID_data [0:`IP_COUNT-1];
	wire [valid_byte_offset-1 : 0] IP_ID_valid [0:`IP_COUNT-1];

	wire [31:0] corrected_out1, corrected_out2, corrected_out3, corrected_out4;
	wire [puf_sig_length-1 : 0] puf_in = {corrected_out4, corrected_out3, corrected_out2, corrected_out1};
	 
	reg ID_found = 1'b0;
    //wire [5 :0]  OutSynCheckBits;
	  
	integer i;
	integer IP_index=0;

	error_module error1 (sig_in[31:0], expected_parity_bits[IP_index][11:0], corrected_out1);
	error_module error2 (sig_in[63:32], expected_parity_bits[IP_index][23:12], corrected_out2);
	error_module error3 (sig_in[95:64], expected_parity_bits[IP_index][35:24], corrected_out3);
	error_module error4 (sig_in[127:96], expected_parity_bits[IP_index][47:36], corrected_out4);
	
			assign expected_sig_data[0] = expected_sig[0][puf_sig_length+valid_byte_offset-1:valid_byte_offset];
			assign expected_sig_valid[0] = expected_sig[0][valid_byte_offset-1:0];
			assign expected_sig_data[1] = expected_sig[1][puf_sig_length+valid_byte_offset-1:valid_byte_offset];
			assign expected_sig_valid[1] = expected_sig[1][valid_byte_offset-1:0];
			assign expected_sig_data[2] = expected_sig[2][puf_sig_length+valid_byte_offset-1:valid_byte_offset];
			assign expected_sig_valid[2] = expected_sig[2][valid_byte_offset-1:0];
			assign expected_sig_data[3] = expected_sig[3][puf_sig_length+valid_byte_offset-1:valid_byte_offset];
			assign expected_sig_valid[3] = expected_sig[3][valid_byte_offset-1:0];
			
			assign control_sig_data[0] = control_sig[0][data_width+valid_byte_offset-1:valid_byte_offset];
			assign control_sig_valid[0] = control_sig[0][valid_byte_offset-1:0];
			assign control_sig_data[1] = control_sig[1][data_width+valid_byte_offset-1:valid_byte_offset];
			assign control_sig_valid[1] = control_sig[1][valid_byte_offset-1:0];
			assign control_sig_data[2] = control_sig[2][data_width+valid_byte_offset-1:valid_byte_offset];
			assign control_sig_valid[2] = control_sig[2][valid_byte_offset-1:0];
			assign control_sig_data[3] = control_sig[3][data_width+valid_byte_offset-1:valid_byte_offset];
			assign control_sig_valid[3] = control_sig[3][valid_byte_offset-1:0];
			
			assign IP_ID_data[0] = IP_ID[0][data_width+valid_byte_offset-1:valid_byte_offset];
			assign IP_ID_valid[0] = IP_ID[0][valid_byte_offset-1:0];
			assign IP_ID_data[1] = IP_ID[1][data_width+valid_byte_offset-1:valid_byte_offset];
			assign IP_ID_valid[1] = IP_ID[1][valid_byte_offset-1:0];
			assign IP_ID_data[2] = IP_ID[2][data_width+valid_byte_offset-1:valid_byte_offset];
			assign IP_ID_valid[2] = IP_ID[2][valid_byte_offset-1:0];
			assign IP_ID_data[3] = IP_ID[3][data_width+valid_byte_offset-1:valid_byte_offset];
			assign IP_ID_valid[3] = IP_ID[3][valid_byte_offset-1:0];
	
    always @ (posedge clk)
	begin
		if(~rst ) begin
			Instruction_reg <=32'b 0;
			control_out <= 32'b0;
			comp_out <= 0;
			status <= 32'b0;
			S_c <= 1'b0;
			A_c <= 0;
			i=0;

			expected_sig[0] = {128'd0, 8'b00000001};
			expected_sig[1] = {128'd0, 8'b00000001};
			expected_sig[2] = {128'd0, 8'b00000001};
			expected_sig[3] = {128'd0, 8'b00000001};
			control_sig[0] = {32'd0, 8'b00000001};
			control_sig[1] = {32'd0, 8'b00000001};
			control_sig[2] = {32'd0, 8'b00000001};
			control_sig[3] = {32'd0, 8'b00000001};
			IP_ID[0] = {32'd0, 8'b00000001};
			IP_ID[1] = {32'd0, 8'b00000001};
			IP_ID[2] = {32'd0, 8'b00000001};
			IP_ID[3] = {32'd0, 8'b00000001};
			expected_parity_bits[0] = 48'd0;
			expected_parity_bits[1] = 48'd0;
			expected_parity_bits[2] = 48'd0;
			expected_parity_bits[3] = 48'd0;

		end
           	else begin	 
      
		case(IP_ID_in)
			IP_ID_data[0]:
			begin 
				if(IP_ID_data[0] == IP_ID_in && IP_ID_valid[0][0] != 1'b1) begin
					IP_index = 0;
					ID_found = 1'b1;
				end
			end
			
			IP_ID_data[1]:
			begin 
				if(IP_ID_data[1] == IP_ID_in && IP_ID_valid[1][0] != 1'b1) begin
					IP_index = 1;
					ID_found = 1'b1;
				end
			end
			
			IP_ID_data[2]:
			begin 
				if(IP_ID_data[2] == IP_ID_in && IP_ID_valid[2][0] != 1'b1) begin
					IP_index = 2;
					ID_found = 1'b1;
				end
			end
			
			IP_ID_data[3]:
			begin 
				if(IP_ID_data[3] == IP_ID_in && IP_ID_valid[3][0] != 1'b1) begin
					IP_index = 3;
					ID_found = 1'b1;
				end
			end
		
			default: ID_found = 1'b0;
		endcase

		case(Instruction_in)
			`IDLE_IN:
				status <= `IDLE; 
		
			`GEN_CHNG:
			begin
				if (ID_found == 1'b1) begin
					if(control_sig_valid[IP_index][0] != 1'b1) begin
						A_c <= 1'b1;
						control_out <= control_sig_data[IP_index];
					end
					else begin
						A_c <= 1'b0;
						status <= `CHNG_NOT_VALID;
					end
				end
				else begin
					status <= `IP_ID_NOT_FOUND;
					A_c <= 1'b0;
				end
			end
				
			`PROV_ID: 
			begin
				if(ID_found == 1'b1) begin
					S_c <= 1'b0;
					status <= `IP_PRESENT;
				end
				else begin
					IP_ID[0+1] <= IP_ID[0];
					IP_ID[1+1] <= IP_ID[1];
					IP_ID[2+1] <= IP_ID[2];
					IP_ID[0][data_width+valid_byte_offset-1:valid_byte_offset] <= IP_ID_in;
					IP_ID[0][0] <= 1'b0;
					S_c <= 1'b1;
				end
			end
			
			`COMPARE: 
			begin
				if (ID_found == 1'b1) begin
					if(expected_sig_valid[IP_index][0] != 1'b1) begin
						if(expected_sig_data[IP_index] == puf_in && sig_valid == 1'b1) begin
							A_c <= 1'b1;
							comp_out <= 1'b1;
						end
						else begin
							A_c <= 1'b1;
							comp_out <= 1'b0;
						end
					end
					else begin
						A_c <= 1'b0;
						status <= `COMP_NOT_VALID;
					end
				end
				else begin
					status <= `IP_ID_NOT_FOUND;
					A_c <= 1'b0;
				end
			end
			
			`PROV_EXP:
			begin
				if (ID_found == 1'b1) begin
					expected_sig[IP_index][puf_sig_length+valid_byte_offset-1:valid_byte_offset] <= sig_in;
					expected_sig[IP_index][0] <= 1'b0;
					S_c <= 1'b1;

						i=0;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=1;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=2;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=3;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=4;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=5;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=6;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						i=7;
						expected_parity_bits[IP_index][0+(6*i)] <= sig_in[2+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[14+(16*i)];
						expected_parity_bits[IP_index][1+(6*i)] <= sig_in[1+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][2+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][3+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[10+(16*i)] ^ sig_in[11+(16*i)] ^ sig_in[12+(16*i)] ^ sig_in[13+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][4+(6*i)] <= sig_in[3+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[12+(16*i)]  ^ sig_in[13+(16*i)] ^ sig_in[15+(16*i)];
						expected_parity_bits[IP_index][5+(6*i)] <= sig_in[0+(16*i)] ^ sig_in[1+(16*i)] ^ sig_in[2+(16*i)] ^ sig_in[3+(16*i)] ^ sig_in[4+(16*i)] ^ sig_in[5+(16*i)] ^ sig_in[6+(16*i)] ^ sig_in[7+(16*i)] ^ sig_in[8+(16*i)] ^ sig_in[9+(16*i)] ^ sig_in[14+(16*i)] ^ sig_in[15+(16*i)];

				end
				else begin
					status <= `IP_ID_NOT_FOUND;
					S_c <= 1'b0;
				end
			end
			
			`STR_CHNG:
			begin
				if (ID_found == 1'b1) begin
					control_sig[IP_index][data_width+valid_byte_offset-1:valid_byte_offset] <= sig_in[31:0];
					control_sig[IP_index][0] <= 1'b0;
					S_c <= 1'b1;
				end
				else begin
					status <= `IP_ID_NOT_FOUND;
					S_c <= 1'b0;
				end
			end
				
		endcase
		end	
    end

 

endmodule


module error_module(data, parity, corrected_out);
	
	input [31:0] data;
	input [11:0] parity;
	
	wire ContG = 1'b1;
	wire ContH = 1'b0;
	wire ContB = 1'b0;
	wire ContE = 1'b0;
	wire ContF = 1'b1;
	wire ContK = 1'b1;
	wire ContL = 1'b1;
	
	wire [15:0] OutDataBus1;
	wire 	ByteParLo1, ByteParHi1;
	wire [15:0] OutDataBus2;
	wire 	ByteParLo2, ByteParHi2;
	wire UncorrError1, UncorrError2;
    wire [5 :0] OutSynCheckBits;
	
	output [31:0] corrected_out;
	
	assign corrected_out = {OutDataBus2, OutDataBus1};
	
	c1908 error_correction_1 (.InDataBus(data[15:0]), .InCheckBits(parity[5:0]), .InExtSynBits(4'b0000), 
	.ContE(ContE), .ContB(ContB), .ContF(ContF), .ContG(ContG), .ContH(ContH), .ContK(ContK), .ContL(ContL),
	.OutDataBus(OutDataBus1), .ByteParLo(ByteParLo1), .ByteParHi(ByteParHi1), .UncorrError(UncorrError1),
	.OutSynCheckBits(OutSynCheckBits));
	
	c1908 error_correction_2 (.InDataBus(data[31:16]), .InCheckBits(parity[11:6]), .InExtSynBits(4'b0000), 
	.ContE(ContE), .ContB(ContB), .ContF(ContF), .ContG(ContG), .ContH(ContH), .ContK(ContK), .ContL(ContL),
	.OutDataBus(OutDataBus2), .ByteParLo(ByteParLo2), .ByteParHi(ByteParHi2), .UncorrError(UncorrError2),
	.OutSynCheckBits(OutSynCheckBits));
	
endmodule



