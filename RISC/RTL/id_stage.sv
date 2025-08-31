// rtl/id_stage.sv
// Instruction Decode (ID) stage
// Simple register file (32 x 32-bit) and a basic decoder for our tiny instruction set.

module id_stage (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [31:0] instr_in,   // instruction from IF
    input  logic [31:0] pc_in,
    output logic [4:0]  rs1, rs2, rd, // register numbers
    output logic [31:0] reg_rs1, reg_rs2, // register values
    output logic [31:0] imm,         // immediate value for loads/stores
    output logic [3:0]  opcode       // simple opcode for EX stage
);

    // Very small register file: 32 registers, x0 is always zero
    logic [31:0] regfile [0:31];

    // For learning: we will use a very small instruction encoding:
    // instr[31:28] -> opcode (4 bits)
    // instr[27:23] -> rd    (5 bits)
    // instr[22:18] -> rs1   (5 bits)
    // instr[17:13] -> rs2   (5 bits)
    // instr[12:0]  -> imm   (13 bits)
    // This is not real RISC-V encoding but keeps learning simple.

    // Decode fields
    assign opcode = instr_in[31:28];
    assign rd     = instr_in[27:23];
    assign rs1    = instr_in[22:18];
    assign rs2    = instr_in[17:13];
    assign imm    = {{19{instr_in[12]}}, instr_in[12:0]}; // sign-extend 13-bit immediate

    // Initialize registers to known values for simulation
    initial begin
        for (int i = 0; i < 32; i++) regfile[i] = 32'h0;
        // Put some sample values to test ADD/SUB
        regfile[1] = 32'd10;
        regfile[2] = 32'd20;
    end

    // Read ports (combinational)
    assign reg_rs1 = (rs1 == 0) ? 32'h0 : regfile[rs1];
    assign reg_rs2 = (rs2 == 0) ? 32'h0 : regfile[rs2];

    // Writeback from WB stage will be handled by separate interface in top module
    // For simple stage-level test, we won't write here.

endmodule

