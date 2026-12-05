
module testbench;

    //import UVM packages and macros
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    //import environment & uart package here
    import uart_pkg::*;

    //clock and reset generation
    logic clk;
    logic reset;

    always #5 clk = ~clk;       //200MHz clock frequency

    initial begin
        reset = 1;
        #12 reset = 0;          //release reset 12ns into simulation
    end

    //connect uart interface and register to config db
    uart_if intfc(clk, rst);
    uvm_config_db#(virtual uart_if)::set(null, "*", "uart_if", intfc);

    //Instantiate DUT
    axiluart DUT (    
            .S_AXI_ACLK         (intfc.clk),
            .S_AXI_ARESETN      (intfc.rst),
            .S_AXI_AWVALID      (),
            .S_AXI_AWREADY      (),
            .S_AXI_AWADDR       (),
            .S_AXI_AWPROT       (),
            .S_AXI_WVALID       (),
            .S_AXI_WREADY       (),
            .S_AXI_WDATA        (),
            .S_AXI_WSTRB        (),
            .S_AXI_BVALID       (),
            .S_AXI_BREADY       (),
            .S_AXI_BRESP        (),
            .S_AXI_ARVALID      (),
            .S_AXI_ARREADY      (),
            .S_AXI_ARADDR       (),
            .S_AXI_ARPROT       (),
            .S_AXI_RVALID       (),
            .S_AXI_RREADY       (),
            .S_AXI_RDATA        (),
            .S_AXI_RRESP        (),
            .i_uart_rx          (),
            .o_uart_tx          (),
            .i_cts_n            (),
            .o_rts_n            (),
            .o_uart_rx_int      (),  //irq
            .o_uart_tx_int      (),  //irq
            .o_uart_rxfifo_int  (),  //irq
            .o_uart_txfifo_int  ()   //irq
    );

    //incude test library
    `include "test_lib.sv"

    initial begin
        $dumpfile("dump.vcd"); $dumpvars;       //dump waveforms
        run_test();
    end

endmodule