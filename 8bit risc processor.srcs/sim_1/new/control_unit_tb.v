`timescale 1ns / 1ps

module control_unit_tb;

    reg [1:0] opcode;

    wire       reg_write;
    wire [1:0] alu_sel;
    wire       alu_src;
    wire       mem_read;
    wire       mem_write;
    wire       branch;

    control_unit uut (
        .opcode(opcode),
        .reg_write(reg_write),
        .alu_sel(alu_sel),
        .alu_src(alu_src),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .branch(branch)
    );

    initial begin

        // ADD
        opcode = 2'b00;
        #10;

        // SUB
        opcode = 2'b01;
        #10;

        // AND
        opcode = 2'b10;
        #10;

        // OR
        opcode = 2'b11;
        #10;

        $finish;
    end

endmodule