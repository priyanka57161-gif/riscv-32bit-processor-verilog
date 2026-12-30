`timescale 1ns/1ps

module tb_riscv_cpu;

    reg clk;
    reg reset;

    wire [31:0] pc_out;
    wire [31:0] instruction_out;
    wire [31:0] alu_result_out;

    integer cycle;

    riscv_cpu dut (
        .clk(clk),
        .reset(reset),
        .pc_out(pc_out),
        .instruction_out(instruction_out),
        .alu_result_out(alu_result_out)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("riscv_cpu.vcd");
        $dumpvars(0, tb_riscv_cpu);

        clk = 0;
        reset = 1;
        cycle = 0;

        #20;
        reset = 0;

        // Execute instructions including BEQ
        for (cycle = 0; cycle < 10; cycle = cycle + 1) begin
            @(posedge clk);
            #1;
            $display(
                "Cycle=%0d PC=%h Instruction=%h ALU=%h",
                cycle,
                pc_out,
                instruction_out,
                alu_result_out
            );
        end

        // Verify registers
        if (dut.REGFILE.registers[1] !== 32'd5)
            $fatal(1, "FAIL: x1 expected 5");

        if (dut.REGFILE.registers[2] !== 32'd10)
            $fatal(1, "FAIL: x2 expected 10");

        if (dut.REGFILE.registers[3] !== 32'd15)
            $fatal(1, "FAIL: x3 expected 15");

        if (dut.REGFILE.registers[4] !== 32'd15)
            $fatal(1, "FAIL: x4 expected 15");

        if (dut.REGFILE.registers[5] !== 32'd0)
            $fatal(1, "FAIL: x5 expected 0");

        if (dut.REGFILE.registers[6] !== 32'd15)
            $fatal(1, "FAIL: x6 expected 15");

        // Verify BEQ behavior
        if (dut.REGFILE.registers[7] !== 32'd0)
            $fatal(1, "FAIL: BEQ did not skip x7 instruction");

        if (dut.REGFILE.registers[8] !== 32'd77)
            $fatal(1, "FAIL: BEQ target instruction did not execute");

        // Verify data memory
        if (dut.DMEM.memory[0] !== 32'd15)
            $fatal(1, "FAIL: Data memory expected 15");

        $display("--------------------------------");
        $display("ALL CPU TESTS PASSED!");
        $display("Register, memory and BEQ checks passed.");
        $display("--------------------------------");

        $finish;
    end

endmodule
