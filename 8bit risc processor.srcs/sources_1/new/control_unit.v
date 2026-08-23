module control_unit (
    input  [1:0] opcode,

    output reg       reg_write,
    output reg [1:0] alu_sel,
    output reg       alu_src,
    output reg       mem_read,
    output reg       mem_write,
    output reg       branch
);

always @(*) begin

    // Default values
    reg_write = 1'b0;
    alu_sel   = 2'b00;
    alu_src   = 1'b0;
    mem_read  = 1'b0;
    mem_write = 1'b0;
    branch    = 1'b0;

    case (opcode)

        // ADD
        2'b00: begin
            reg_write = 1'b1;
            alu_sel   = 2'b00;
        end

        // SUB
        2'b01: begin
            reg_write = 1'b1;
            alu_sel   = 2'b01;
        end

        // AND
        2'b10: begin
            reg_write = 1'b1;
            alu_sel   = 2'b10;
        end

        // OR
        2'b11: begin
            reg_write = 1'b1;
            alu_sel   = 2'b11;
        end

    endcase

end

endmodule