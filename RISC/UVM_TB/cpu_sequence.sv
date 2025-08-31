// uvm_tb/cpu_sequence.sv
// Simple UVM sequence that would (in a full UVM environment) generate instruction transactions.
// This is illustrative and beginner-friendly.

`include "uvm_macros.svh"
import uvm_pkg::*;

class cpu_sequence extends uvm_sequence #(uvm_sequence_item);
    `uvm_object_utils(cpu_sequence)

    function new(string name = "cpu_sequence");
        super.new(name);
    endfunction

    virtual task body();
        uvm_sequence_item item;
        // In a complete environment, we'd create and start multiple items.
        // For simplicity, we just print what would be sent.
        `uvm_info("CPU_SEQ", "Sequence running: would generate ADD, SUB, LW, SW, HALT", UVM_MEDIUM)
    endtask
endclass

