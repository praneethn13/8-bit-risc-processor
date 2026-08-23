module instruction_memory (
    input  [7:0] address,
    output reg [7:0] instruction
);

reg [7:0] memory [0:255];
integer i;

initial begin

    // ADD R0 + R1 -> R2
    memory[0] = 8'h06;

    // SUB R2 - R1 -> R3
    memory[1] = 8'h67;

    // NOP
    memory[2] = 8'h00;
    memory[3] = 8'h00;

    for (i = 4; i < 256; i = i + 1)
        memory[i] = 8'h00;

end

always @(*) begin
    instruction = memory[address];
end

endmodule