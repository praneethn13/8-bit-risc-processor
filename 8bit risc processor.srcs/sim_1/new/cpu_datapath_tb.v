`timescale 1ns / 1ps

module cpu_datapath_tb;

    reg clk;
    reg reset;

    wire [7:0] pc;
    wire [7:0] instruction;
    wire [7:0] alu_result;
    wire zero;

    cpu_datapath uut (
        .clk(clk),
        .reset(reset),
        .pc(pc),
        .instruction(instruction),
        .alu_result(alu_result),
        .zero(zero)
    );

    // Clock: 10 ns period
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;

        // Reset processor
        #10;

        reset = 0;

        // Allow processor to run
        #50;

        $finish;

    end

endmodule