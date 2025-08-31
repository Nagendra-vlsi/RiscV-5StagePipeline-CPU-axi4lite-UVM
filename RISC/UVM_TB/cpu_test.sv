// uvm_tb/cpu_test.sv
`include "uvm_macros.svh"
import uvm_pkg::*;

class cpu_test extends uvm_test;
    `uvm_component_utils(cpu_test)
    cpu_env env;

    function new(string name = "cpu_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = cpu_env::type_id::create("env", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        `uvm_info("CPU_TEST", "Running CPU UVM test (simplified)", UVM_MEDIUM)
        // In full test: create sequences and start them.
    endtask
endclass

