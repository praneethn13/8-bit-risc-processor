`timescale 1ns / 1ps

module cpu_tb;

    reg clk;
    reg reset;

    wire [7:0] pc;
    wire [7:0] instruction;
    wire [7:0] alu_result;
    wire zero;

    // Instantiate CPU
    cpu uut (
        .clk(clk),
        .reset(reset),
        .pc(pc),
        .instruction(instruction),
        .alu_result(alu_result),
        .zero(zero)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initial values
        clk = 0;
        reset = 1;

        // Hold reset
        #10;

        // Release reset
        reset = 0;

        // Let CPU run
        #100;

        // Reset again
        reset = 1;

        #10;

        $finish;

    end

endmodule