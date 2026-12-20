module nand4 (output reg Y, input A, B, C, D);
always @ (A or B or C or D) begin
    if (A == 1'b1 & B == 1'b1 & C == 1'b1 & D == 1'b1) begin
        Y = 1'b0;
    end
    else 
        Y = 1'b1; 
end
endmodule
