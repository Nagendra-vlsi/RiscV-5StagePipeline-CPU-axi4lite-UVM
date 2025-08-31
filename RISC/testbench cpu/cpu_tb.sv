// tb/cpu_tb.sv
// Simple testbench to run cpu_top in EDA Playground.
// This testbench will run the CPU for some cycles and print register snapshots.

`timescale 1ns/1ps
module cpu_tb;

    logic clk;
    logic rst_n;
    logic done;

    // instantiate CPU
    cpu_top dut (
        .clk(clk),
        .rst_n(rst_n),
        .done(done)
    );

    // Clock generator
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100 MHz style (10 ns period)
    end

    // Stimulus
    initial begin
        // waveform option in EDA Playground will show waves
        rst_n = 0;
        #20;
        rst_n = 1;

        // Run for limited cycles or until HALT seen
        repeat (200) begin
            @(posedge clk);
            if (done) begin
                $display("Simulation: HALT detected, stopping at time %0t", $time);
                #10;
                $finish;
            end
        end

        $display("Simulation timeout, finishing.");
        $finish;
    end

endmodule

