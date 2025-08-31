// rtl/cpu_top.sv
// Top module connecting all five stages (simplified).
// NOTE: To keep design readable, pipeline registers are simplified / not all hazards are handled.

module cpu_top (
    input  logic clk,
    input  logic rst_n,
    output logic done // set when HALT executed
);

    // IF outputs
    logic [31:0] pc;
    logic [31:0] instr;

    // ID outputs
    logic [4:0]  rs1, rs2, rd;
    logic [31:0] rs1_val, rs2_val, imm;
    logic [3:0]  opcode;

    // EX outputs
    logic [31:0] alu_result;
    logic        zero_flag;

    // MEM interface
    logic mem_read, mem_write;
    logic [31:0] mem_addr;
    logic [31:0] mem_wr_data;
    logic [31:0] mem_rd_data;

    // WB
    logic mem_to_reg;
    logic [31:0] wb_data;

    // Simple register file here in top to allow writeback
    logic [31:0] regfile [0:31];

    // Instantiate IF
    if_stage u_if (
        .clk(clk), .rst_n(rst_n),
        .stall(1'b0),
        .branch_taken(1'b0),
        .branch_target(32'd0),
        .pc(pc),
        .instr(instr)
    );

    // Instantiate ID
    id_stage u_id (
        .clk(clk), .rst_n(rst_n),
        .instr_in(instr), .pc_in(pc),
        .rs1(rs1), .rs2(rs2), .rd(rd),
        .reg_rs1(rs1_val), .reg_rs2(rs2_val),
        .imm(imm), .opcode(opcode)
    );

    // EX
    ex_stage u_ex (
        .clk(clk), .rst_n(rst_n),
        .opcode(opcode), .rs1_val(rs1_val), .rs2_val(rs2_val), .imm(imm),
        .alu_result(alu_result), .zero_flag(zero_flag)
    );

    // MEM control signals based on opcode
    // For our tiny ISA:
    // opcode 0x0 -> ADD (no mem)
    // opcode 0x1 -> SUB (no mem)
    // opcode 0x2 -> LW  (load)
    // opcode 0x3 -> SW  (store)
    always_comb begin
        mem_read  = (opcode == 4'h2);
        mem_write = (opcode == 4'h3);
        mem_addr  = alu_result;
        mem_wr_data = rs2_val;
        mem_to_reg = (opcode == 4'h2);
    end

    mem_stage u_mem (
        .clk(clk), .rst_n(rst_n),
        .mem_read(mem_read), .mem_write(mem_write),
        .addr(mem_addr), .write_data(mem_wr_data),
        .read_data(mem_rd_data)
    );

    // WB
    wb_stage u_wb (
        .clk(clk), .rst_n(rst_n),
        .alu_result(alu_result), .mem_data(mem_rd_data),
        .mem_to_reg(mem_to_reg), .wb_data(wb_data)
    );

    // Simple writeback to register file
    // For demonstration: we write wb_data into regfile[rd] when rd != 0
    // and if instruction is not HALT.
    logic is_halt;
    assign is_halt = (instr == 32'h80000001); // HALT sentinel used in IF stage ROM

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (int i = 0; i < 32; i++) regfile[i] <= 32'h0;
        end else begin
            if (!is_halt && rd != 0) begin
                regfile[rd] <= wb_data;
            end
        end
    end

    // Indicate when HALT encountered (we set done high one cycle after HALT fetch)
    logic halt_seen;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            halt_seen <= 1'b0;
        end else begin
            if (instr == 32'h80000001) halt_seen <= 1'b1;
            if (halt_seen) begin
                // We can stop simulation externally when done=1
            end
        end
    end

    assign done = halt_seen;

endmodule

