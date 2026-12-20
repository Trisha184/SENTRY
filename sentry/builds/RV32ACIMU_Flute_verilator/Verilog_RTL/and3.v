module and3 (output reg Y, input A, B, C);
always @ (A or B or C) begin
    if (A == 1'b1 & B == 1'b1 & C == 1'b1) begin
        Y = 1'b1;
    end
    else 
        Y = 1'b0; 
end
endmodule
