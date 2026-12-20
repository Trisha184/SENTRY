module uart_tw(s_axis_tdata, prescale, m_axis_tdata, clk, rst, s_axis_tvalid, m_axis_tready, rxd, s_axis_tready,m_axis_tvalid,txd,tx_busy,rx_busy,rx_overrun_error,rx_frame_error, WSI, WRSTN, SelectWIR, ShiftWR, CaptureWR, WSO,puf_control,puf_out,isUnlocked);

wire [30:0] CTI;input [7:0] s_axis_tdata ;
input [15:0] prescale ;
output [7:0] m_axis_tdata ;
input clk ;
input rst ;
input s_axis_tvalid ;
input m_axis_tready ;
input rxd ;
output s_axis_tready ;
input WSI ;
input WRSTN ;
input SelectWIR ;
input ShiftWR ;
input CaptureWR ;
output WSO ;
input puf_control ;
output isUnlocked;
output [ 127:0] puf_out ;

  output m_axis_tvalid, txd, tx_busy, rx_busy, rx_overrun_error,
         rx_frame_error;

wire Scan_en, Hold_en_incell, Hold_en_outcell;
wire test_din, test_dout;
wire Bypass_d, Bypass_q;
wire WIR_din, WIR_2_q, WIR_1_q, WIR_dout;
wire CK;
wire [7:0] s_axis_tdata_out;
wire [15:0] prescale_out;
wire [7:0] m_axis_tdata_out;
assign CK = clk;
assign Scan_en = (WRSTN) ? ShiftWR : 1'b0;
assign Hold_en_incell = (WRSTN) ? 1'b0 : (({WIR_2_q, WIR_1_q, WIR_dout}==3'b010) ? (~CaptureWR) : 1);  //WIR==3'b010 EXTEST
assign Hold_en_outcell = (WRSTN) ? 1'b0 : (({WIR_2_q, WIR_1_q, WIR_dout}==3'b100) ? 1 : (~CaptureWR));  //WIR==3'b100 INTEST
assign test_din = (WRSTN && Scan_en && SelectWIR==1'b0 && {WIR_2_q, WIR_1_q, WIR_dout}!=3'b001) ? WSI : 1'b0;
assign Bypass_d = (WRSTN && Scan_en && SelectWIR==1'b0 && {WIR_2_q, WIR_1_q, WIR_dout}==3'b001) ? WSI : 1'b0;  //WIR==3'b001 BYPASS
assign WIR_din = (WRSTN && Scan_en && SelectWIR==1'b1) ? WSI : 1'b0;
assign WSO = (~WRSTN) ? 1'b0 : (SelectWIR ? WIR_dout : (({WIR_2_q, WIR_1_q, WIR_dout}==3'b001) ? Bypass_q : test_dout));
genvar i;
WBC WBC_first(.clk(CK), .CTI(test_din), .CFI(s_axis_tdata[0]), .Scan_en(Scan_en), .Hold_en(Hold_en_incell), .CTO(CTI[0]), .CFO(s_axis_tdata_out[0]));
generate 
for (i=0; i<7; i=i+1)
begin 
WBC WBC_s_a(.clk(CK), .CTI(CTI[i+0]), .CFI(s_axis_tdata[i+1]), .Scan_en(Scan_en), .Hold_en(Hold_en_incell), .CTO(CTI[i+1+0]), .CFO(s_axis_tdata_out[i+1]));
end 
endgenerate 
generate 
for (i=0; i<16; i=i+1)
begin 
WBC WBC_pre(.clk(CK), .CTI(CTI[i+7]), .CFI(prescale[i]), .Scan_en(Scan_en), .Hold_en(Hold_en_incell), .CTO(CTI[i+1+7]), .CFO(prescale_out[i]));
end 
endgenerate 
generate 
for (i=0; i<7; i=i+1)
begin 
WBC WBC_m_a(.clk(CK), .CTI(CTI[i+23]), .CFI(m_axis_tdata[i]), .Scan_en(Scan_en), .Hold_en(Hold_en_incell), .CTO(CTI[i+1+23]), .CFO(m_axis_tdata_out[i]));
end 
endgenerate 
WBC WBC_end(.clk(CK), .CTI(CTI[30]), .CFI(m_axis_tdata[7]), .Scan_en(Scan_en), .Hold_en(Hold_en_incell), .CTO(test_dout), .CFO(m_axis_tdata_out[7]));


uart_obf_generic uart_obf_puf_instance(.s_axis_tdata(s_axis_tdata_out),
.prescale(prescale_out),
.m_axis_tdata(m_axis_tdata),
.clk(clk),
.rst(rst),
.s_axis_tvalid(s_axis_tvalid),
.m_axis_tready(m_axis_tready),
.rxd(rxd),
.s_axis_tready(s_axis_tready),
.m_axis_tvalid(m_axis_tvalid), 
.txd(txd),
.tx_busy(tx_busy),
.rx_busy(rx_busy),
.rx_overrun_error(rx_overrun_error),
//.puf_control(puf_control),
//.puf_out(puf_out),
.rx_frame_error(rx_frame_error),
.isUnlocked(isUnlocked));

endmodule
// D flip-flop

module dff (CK,Q,D);
input CK,D;
output Q;
reg Q ;
always @(posedge CK)
   Q <=D;
endmodule
// 2:1 MUX

module MUX (sel, in0, in1, out);
input sel, in0, in1;
output out;
assign out = sel? in1 : in0;
endmodule
// Wrapper boundary cell

module WBC (clk, CTI, CFI, Scan_en, Hold_en, CTO, CFO);
input clk, CTI, CFI, Scan_en, Hold_en;
output CTO, CFO;
wire DIN;
MUX MUX_in(.sel(Scan_en), .in0(CFO), .in1(CTI), .out(DIN));
MUX MUX_out(.sel(Hold_en), .in0(CFI), .in1(CTO), .out(CFO));
dff dff_1(.CK(clk), .Q(CTO), .D(DIN));
endmodule
