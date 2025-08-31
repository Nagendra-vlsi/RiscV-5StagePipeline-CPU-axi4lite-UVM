// rtl/mem_stage.sv
// Memory stage: simple data memory (read/write). This is a word-addressable memory.

module mem_stage (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        mem_read,   // 1 = load, 0 = no load
    input  logic        mem_write,  // 1 = store
    input  logic [31:0] addr,       // byte address
    input  logic [31:0] write_data, // data to write (for store)
    output logic [31:0] read_data   // data read (for load)
);

    logic [31:0] data_mem [0:127]; // 128 words of memory (small)

    // Initialize memory with zeros (and some example data)
    initial begin
        for (int i = 0; i < 128; i++) data_mem[i] = 32'h0;
        // Example memory value for load
        data_mem[4] = 32'h12345678;
    end

    // Read is combinational (simple model)
    assign read_data = (mem_read) ? data_mem[addr[8:2]] : 32'h0;

    // Write on rising edge
    always_ff @(posedge clk) begin
        if (mem_write) begin
            data_mem[addr[8:2]] <= write_data;
        end
    end

endmodule

