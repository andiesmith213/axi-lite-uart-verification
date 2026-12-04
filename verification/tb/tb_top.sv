
module tb_top;

    //import UVM packages and macros
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    //import environment & uart package here
    import uart_pkg::*;

    //dump waveforms
    // initial begin
    //     $dumpfile("dump.vcd"); $dumpvars;
    // end

    //incude testbench and test library
    `include "testbench.sv"
    `include "test_lib.sv"

    initial begin
        run_test();
    end

endmodule