// uvm_tb/cpu_monitor.sv
`include "uvm_macros.svh"
import uvm_pkg::*;

class cpu_monitor extends uvm_component;
    `uvm_component_utils(cpu_monitor)
    function new(string name, uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        `uvm_info("CPU_MON", "Monitor started (observes DUT) - simplified", UVM_LOW)
        // In full env, this watches DUT signals and sends transactions to scoreboard
    endtask
endclass

