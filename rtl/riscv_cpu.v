module riscv_cpu (
    input  wire        clk,
    input  wire        reset,
    output wire [31:0] pc_out,
    output wire [31:0] instruction_out,
    output wire [31:0] alu_result_out
);

    wire [31:0] pc;
    wire [31:0] next_pc;
    wire [31:0] pc_plus4;

    wire [31:0] instruction;
    wire [31:0] immediate;

    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] alu_operand_b;
    wire [31:0] alu_result;
    wire        alu_zero;

    wire [31:0] memory_read_data;
    wire [31:0] write_back_data;

    wire        reg_write;
    wire        alu_src;
    wire        mem_read;
    wire        mem_write;
    wire        mem_to_reg;
    wire        branch;
    wire [3:0]  alu_control;

    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [4:0] rd;

    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];
    assign rd  = instruction[11:7];

    assign pc_plus4 = pc + 32'd4;

    assign alu_operand_b =
        alu_src ? immediate : read_data2;

    assign write_back_data =
        mem_to_reg ? memory_read_data : alu_result;

    assign next_pc =
        (branch && alu_zero) ? (pc + immediate) : pc_plus4;

    assign pc_out = pc;
    assign instruction_out = instruction;
    assign alu_result_out = alu_result;

    // Program Counter
    program_counter PC (
        .clk(clk),
        .reset(reset),
        .pc_write(1'b1),
        .next_pc(next_pc),
        .pc(pc)
    );

    // Instruction Memory
    instruction_memory IMEM (
        .address(pc),
        .instruction(instruction)
    );

    // Control Unit
    control_unit CONTROL (
        .opcode(instruction[6:0]),
        .funct3(instruction[14:12]),
        .funct7(instruction[31:25]),
        .reg_write(reg_write),
        .alu_src(alu_src),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .mem_to_reg(mem_to_reg),
        .branch(branch),
        .alu_control(alu_control)
    );

    // Register File
    register_file REGFILE (
        .clk(clk),
        .reset(reset),
        .reg_write(reg_write),
        .rs1_addr(rs1),
        .rs2_addr(rs2),
        .rd_addr(rd),
        .write_data(write_back_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Immediate Generator
    imm_gen IMM (
        .instruction(instruction),
        .immediate(immediate)
    );

    // ALU
    alu ALU (
        .a(read_data1),
        .b(alu_operand_b),
        .alu_control(alu_control),
        .result(alu_result),
        .zero(alu_zero)
    );

    // Data Memory
    data_memory DMEM (
        .clk(clk),
        .reset(reset),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .address(alu_result),
        .write_data(read_data2),
        .read_data(memory_read_data)
    );

endmodule
