// uvm_tb/cpu_driver.sv
// Simplified driver skeleton - illustrates where driver would place instructions onto DUT interface.

`include "uvm_macros.svh"
import uvm_pkg::*;

class cpu_driver extends uvm_driver #(uvm_sequence_item);
    `uvm_component_utils(cpu_driver)

    function new(string name = "cpu_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        `uvm_info("CPU_DRV", "Driver run_phase started (simplified)", UVM_LOW)
        // Normally we'd fetch sequence_items and drive DUT signals.
    endtask
endclass

