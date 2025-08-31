// uvm_tb/cpu_scoreboard.sv
`include "uvm_macros.svh"
import uvm_pkg::*;

class cpu_scoreboard extends uvm_component;
    `uvm_component_utils(cpu_scoreboard)
    function new(string name, uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        `uvm_info("CPU_SB", "Scoreboard build (simplified)", UVM_LOW)
    endfunction

    virtual task run_phase(uvm_phase phase);
        `uvm_info("CPU_SB", "Scoreboard running - simplified", UVM_LOW)
    endtask
endclass

