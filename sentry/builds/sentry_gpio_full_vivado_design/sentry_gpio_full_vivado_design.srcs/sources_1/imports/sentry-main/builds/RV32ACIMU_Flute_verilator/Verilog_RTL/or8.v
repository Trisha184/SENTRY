module or8 (output reg Y, input A, B, C, D, E, F, G , H);
always @ (A or B or C or D or E or F or G or H) begin
    if (A == 1'b0 & B == 1'b0 & C == 1'b0 & D == 1'b0 & E == 1'b0 & F == 1'b0  & G == 1'b0 & H == 1'b0) begin
        Y = 1'b0;
    end
    else 
        Y = 1'b1; 
end
endmodule
