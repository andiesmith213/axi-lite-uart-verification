
interface uart_if(
    //pass clock and reset to interface
    input logic clk,
    input logic rst
);

    //all other signals are internal to the interface
    logic AXI_AWVALID;
    logic AXI_AWREADY;
    logic AXI_AWADDR;
    logic AXI_AWPROT;
    logic AXI_WVALID;
    logic AXI_WREADY;
    logic AXI_WDATA;
    logic AXI_WSTRB;
    logic AXI_BVALID;
    logic AXI_BREADY;
    logic AXI_BRESP;
    logic AXI_ARVALID;
    logic AXI_ARREADY;
    logic AXI_ARADDR;
    logic AXI_ARPROT;
    logic AXI_RVALID;
    logic AXI_RREADY;
    logic AXI_RDATA;
    logic AXI_RRESP;
    logic uart_rx;
    logic uart_tx;
    // logic cts_n;
    // logic rts_n;
    logic uart_rx_irq;
    logic uart_tx_irq;
    logic uart_rxfifo_irq;
    logic uart_txfifo_irq;

endinterface