`timescale 1ns / 1ps

module register_file_tb;

    reg clk;
    reg reset;
    reg reg_write;
    reg [1:0] read_addr1;
    reg [1:0] read_addr2;
    reg [1:0] write_addr;
    reg [7:0] write_data;

    wire [7:0] read_data1;
    wire [7:0] read_data2;

    register_file uut (
        .clk(clk),
        .reset(reset),
        .reg_write(reg_write),
        .read_addr1(read_addr1),
        .read_addr2(read_addr2),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        reg_write = 0;
        read_addr1 = 0;
        read_addr2 = 0;
        write_addr = 0;
        write_data = 0;

        // Reset registers
        #10;
        reset = 0;

        // Write 25 into register 1
        reg_write = 1;
        write_addr = 2'b01;
        write_data = 8'd25;
        #10;

        // Write 50 into register 2
        write_addr = 2'b10;
        write_data = 8'd50;
        #10;

        // Stop writing
        reg_write = 0;

        // Read registers 1 and 2
        read_addr1 = 2'b01;
        read_addr2 = 2'b10;
        #10;

        // Read registers 0 and 3
        read_addr1 = 2'b00;
        read_addr2 = 2'b11;
        #10;

        $finish;
    end

endmodule