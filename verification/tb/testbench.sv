
module testbench;

    timeunit 1ns;
    timeprecision 100ps;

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
    uart_if intfc(clk, reset);
    initial begin
        uvm_config_db#(virtual uart_if)::set(uvm_root::get(), "*", "vif", intfc);
    end

    //Instantiate DUT
    axiluart DUT (    
            .S_AXI_ACLK         (intfc.clk),
            .S_AXI_ARESETN      (intfc.reset),
            .S_AXI_AWVALID      (intfc.AXI_AWVALID),
            .S_AXI_AWREADY      (intfc.AXI_AWREADY),
            .S_AXI_AWADDR       (intfc.AXI_AWADDR),
            .S_AXI_AWPROT       (intfc.AXI_AWPROT),
            .S_AXI_WVALID       (intfc.AXI_WVALID),
            .S_AXI_WREADY       (intfc.AXI_WREADY),
            .S_AXI_WDATA        (intfc.AXI_WDATA),
            .S_AXI_WSTRB        (intfc.AXI_WSTRB),
            .S_AXI_BVALID       (intfc.AXI_BVALID),
            .S_AXI_BREADY       (intfc.AXI_BREADY),
            .S_AXI_BRESP        (intfc.AXI_BRESP),
            .S_AXI_ARVALID      (intfc.AXI_ARVALID),
            .S_AXI_ARREADY      (intfc.AXI_ARREADY),
            .S_AXI_ARADDR       (intfc.AXI_ARADDR),
            .S_AXI_ARPROT       (intfc.AXI_ARPROT),
            .S_AXI_RVALID       (intfc.AXI_RVALID),
            .S_AXI_RREADY       (intfc.AXI_RREADY),
            .S_AXI_RDATA        (intfc.AXI_RDATA),
            .S_AXI_RRESP        (intfc.AXI_RRESP),
            .i_uart_rx          (intfc.uart_rx),
            .o_uart_tx          (intfc.uart_tx),
            // .i_cts_n            (),
            // .o_rts_n            (),
            .o_uart_rx_int      (intfc.uart_rx_irq),  
            .o_uart_tx_int      (intfc.uart_tx_irq),  
            .o_uart_rxfifo_int  (intfc.uart_rxfifo_irq),  
            .o_uart_txfifo_int  (intfc.uart_txfifo_irq)   
    );

    //incude test library
    `include "test_lib.sv"

    initial begin
        $dumpfile("dump.vcd"); $dumpvars;       //dump waveforms
        run_test();
    end

endmodule