module instruction_memory (
    input  wire [31:0] address,
    output reg  [31:0] instruction
);

    reg [31:0] memory [0:255];
    integer i;

    initial begin
        // Initialize instruction memory
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 32'h00000013; // NOP (ADDI x0,x0,0)

        // Sample RISC-V instructions
        memory[0] = 32'h00500093; // ADDI x1, x0, 5
        memory[1] = 32'h00A00113; // ADDI x2, x0, 10
        memory[2] = 32'h002081B3; // ADD x3, x1, x2
        memory[3] = 32'h40208233; // SUB x4, x1, x2
        memory[4] = 32'h0020F2B3; // AND x5, x1, x2
        memory[5] = 32'h0020E333; // OR x6, x1, x2
        memory[6] = 32'h00302023; // SW x3, 0(x0)
        memory[7] = 32'h00002203; // LW x4, 0(x0)
    end

    always @(*) begin
        if (address[31:10] == 22'd0)
            instruction = memory[address[9:2]];
        else
            instruction = 32'h00000013;
    end

endmodule
