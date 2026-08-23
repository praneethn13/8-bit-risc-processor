module program_counter (
    input        clk,
    input        reset,
    input        pc_enable,
    input  [7:0] pc_next,
    output reg [7:0] pc
);

always @(posedge clk) begin
    if (reset)
        pc <= 8'b0;
    else if (pc_enable)
        pc <= pc_next;
end

endmodule