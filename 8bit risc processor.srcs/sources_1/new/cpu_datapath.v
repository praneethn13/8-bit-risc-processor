module cpu_datapath (
    input        clk,
    input        reset,

    output [7:0] pc,
    output [7:0] instruction,
    output [7:0] alu_result,
    output       zero
);

    wire [1:0] opcode;
    wire [1:0] rs1;
    wire [1:0] rs2;
    wire [1:0] rd;

    assign opcode = instruction[7:6];
    assign rs1    = instruction[5:4];
    assign rs2    = instruction[3:2];
    assign rd     = instruction[1:0];

    wire       reg_write;
    wire [1:0] alu_sel;
    wire       alu_src;
    wire       mem_read;
    wire       mem_write;
    wire       branch;

    wire [7:0] read_data1;
    wire [7:0] read_data2;

    wire [7:0] pc_next;

    assign pc_next = pc + 8'd1;

    program_counter PC (
        .clk(clk),
        .reset(reset),
        .pc_enable(1'b1),
        .pc_next(pc_next),
        .pc(pc)
    );

    instruction_memory IM (
        .address(pc),
        .instruction(instruction)
    );

    control_unit CU (
        .opcode(opcode),
        .reg_write(reg_write),
        .alu_sel(alu_sel),
        .alu_src(alu_src),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .branch(branch)
    );

    register_file RF (
        .clk(clk),
        .reset(reset),
        .reg_write(reg_write),
        .read_addr1(rs1),
        .read_addr2(rs2),
        .write_addr(rd),
        .write_data(alu_result),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    alu ALU (
        .a(read_data1),
        .b(read_data2),
        .alu_sel(alu_sel),
        .result(alu_result),
        .zero(zero)
    );

endmodule