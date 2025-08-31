// rtl/wb_stage.sv
// Write Back (WB) stage: selects between ALU result and memory read
// to write into register file in the top module.

module wb_stage (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [31:0] alu_result,
    input  logic [31:0] mem_data,
    input  logic        mem_to_reg, // 1 = write memory data, 0 = write ALU
    output logic [31:0] wb_data
);

    assign wb_data = (mem_to_reg) ? mem_data : alu_result;

endmodule

