module alu (
    input  [7:0] a,
    input  [7:0] b,
    input  [1:0] alu_sel,
    output reg [7:0] result,
    output reg       zero
);
always @(*) begin
    case (alu_sel)
        2'b00: result = a + b;
        2'b01: result = a - b;
        2'b10: result = a & b;
        2'b11: result = a | b;
        default: result = 8'b0;
    endcase
   if (result == 8'b0)
        zero = 1'b1;
    else
        zero = 1'b0;
end
endmodule