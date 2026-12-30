module register_file (
    input wire clk,
    input wire reset,

    input wire reg_write,

    input wire [4:0] rs1_addr,
    input wire [4:0] rs2_addr,
    input wire [4:0] rd_addr,

    input wire [31:0] write_data,

    output wire [31:0] read_data1,
    output wire [31:0] read_data2
);

    reg [31:0] registers [0:31];
    integer i;

    // Synchronous reset and register write
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'd0;
        end
        else if (reg_write && (rd_addr != 5'd0)) begin
            registers[rd_addr] <= write_data;
        end
    end

    // Two asynchronous read ports
    assign read_data1 =
        (rs1_addr == 5'd0) ? 32'd0 : registers[rs1_addr];

    assign read_data2 =
        (rs2_addr == 5'd0) ? 32'd0 : registers[rs2_addr];

endmodule
