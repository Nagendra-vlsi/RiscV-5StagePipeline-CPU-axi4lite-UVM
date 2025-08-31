// rtl/if_stage.sv
// Instruction Fetch stage (IF)
// Very simple: program counter (PC) + small instruction ROM.
// Comments written for non-VLSI beginners.

module if_stage (
    input  logic        clk,
    input  logic        rst_n,        // active low reset
    input  logic        stall,        // stall pipeline (not used in simple CPU)
    input  logic        branch_taken, // if branch/jump happens (not used in this simple design)
    input  logic [31:0] branch_target,// branch target address
    output logic [31:0] pc,           // current PC
    output logic [31:0] instr         // fetched instruction (32-bit)
);

    // Program counter register
    logic [31:0] pc_reg, pc_next;

    // Simple instruction memory - small ROM encoded here as array
    // For learning, we store instructions directly in the IF stage.
    // In real CPU, instruction memory is separate.
    logic [31:0] instr_mem [0:31];

    // Initialize a tiny program (on simulation start)
    initial begin
        // Format: custom small encoding (we'll explain in docs)
        // We'll use simple constants to represent instructions:
        // 0x00000001 : HALT
        // 0xA0000000 : Example: ADD r1, r2, r3  (we decode later)
        // Below are placeholder instructions for demonstration.
        instr_mem[0] = 32'h80000001; // HALT (we'll stop after executing)
        instr_mem[1] = 32'h00000000;
        instr_mem[2] = 32'h00000000;
        // Others default to NOP (0)
        for (int i = 3; i < 32; i++) instr_mem[i] = 32'h00000000;
    end

    // PC update logic
    always_comb begin
        if (!rst_n)
            pc_next = 32'h0;
        else if (branch_taken)
            pc_next = branch_target;
        else
            pc_next = pc_reg + 4; // advance to next instruction
    end

    // PC register update
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) pc_reg <= 32'h0;
        else pc_reg <= pc_next;
    end

    // Output assignments
    assign pc    = pc_reg;
    assign instr = instr_mem[pc_reg[6:2]]; // using lower bits to index (word address)

endmodule

