// rtl/ex_stage.sv
// Execute (EX) stage: simple ALU supporting ADD and SUB + compute address for LW/SW.

module ex_stage (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [3:0]  opcode,    // operation code from ID
    input  logic [31:0] rs1_val,
    input  logic [31:0] rs2_val,
    input  logic [31:0] imm,
    output logic [31:0] alu_result,
    output logic        zero_flag  // example flag
);

    always_comb begin
        alu_result = 32'h0;
        case (opcode)
            4'h0: alu_result = rs1_val + rs2_val; // ADD
            4'h1: alu_result = rs1_val - rs2_val; // SUB
            4'h2: alu_result = rs1_val + imm;     // ADDI / address calc for loads
            4'h3: alu_result = rs2_val + imm;     // store address (example)
            default: alu_result = 32'hDEADBEEF;   // unknown opcode (makes debugging obvious)
        endcase
        zero_flag = (alu_result == 0);
    end

endmodule

