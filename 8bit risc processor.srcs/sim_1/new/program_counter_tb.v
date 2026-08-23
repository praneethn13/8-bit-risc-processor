`timescale 1ns / 1ps

module program_counter_tb;

    reg clk;
    reg reset;
    reg pc_enable;
    reg [7:0] pc_next;
    wire [7:0] pc;

    program_counter uut (
        .clk(clk),
        .reset(reset),
        .pc_enable(pc_enable),
        .pc_next(pc_next),
        .pc(pc)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        pc_enable = 0;
        pc_next = 8'h00;

        #10;
        reset = 0;

        // Load PC with 10
        pc_enable = 1;
        pc_next = 8'h0A;

        #10;

        // Load PC with 20
        pc_next = 8'h14;

        #10;

        // Disable PC update
        pc_enable = 0;
        pc_next = 8'hFF;

        #10;

        // Reset
        reset = 1;

        #10;

        $finish;
    end

endmodule