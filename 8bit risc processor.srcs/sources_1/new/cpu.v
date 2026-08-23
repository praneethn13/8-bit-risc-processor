module cpu (
    input        clk,
    input        reset,

    output [7:0] pc,
    output [7:0] instruction,
    output [7:0] alu_result,
    output       zero
);

    cpu_datapath DP (
        .clk(clk),
        .reset(reset),
        .pc(pc),
        .instruction(instruction),
        .alu_result(alu_result),
        .zero(zero)
    );

endmodule