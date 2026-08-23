`timescale 1ns / 1ps

module alu_tb;

    reg  [7:0] a;
    reg  [7:0] b;
    reg  [1:0] alu_sel;
    wire [7:0] result;
    wire       zero;

    alu uut (
        .a(a),
        .b(b),
        .alu_sel(alu_sel),
        .result(result),
        .zero(zero)
    );

    initial begin

        // ADD: 5 + 3 = 8
        a = 8'd5;
        b = 8'd3;
        alu_sel = 2'b00;
        #10;

        // SUB: 5 - 3 = 2
        alu_sel = 2'b01;
        #10;

        // AND: 5 & 3 = 1
        alu_sel = 2'b10;
        #10;

        // OR: 5 | 3 = 7
        alu_sel = 2'b11;
        #10;

        // ZERO FLAG: 5 - 5 = 0
        a = 8'd5;
        b = 8'd5;
        alu_sel = 2'b01;
        #10;

        $finish;

    end

endmodule