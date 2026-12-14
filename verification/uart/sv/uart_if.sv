
interface uart_if(
    //pass clock and reset to interface
    input logic clk,
    input logic reset
);

    //all other signals are internal to the interface
    //write signals
    logic           AXI_AWVALID;
    logic           AXI_AWREADY;
    logic [3:0]     AXI_AWADDR;
    logic [2:0]     AXI_AWPROT;
    logic           AXI_WVALID;
    logic           AXI_WREADY;
    logic [31:0]    AXI_WDATA;
    logic [3:0]     AXI_WSTRB;

    //write response signals
    logic           AXI_BVALID;
    logic           AXI_BREADY;
    logic [1:0]     AXI_BRESP;

    //read signals
    logic           AXI_ARVALID;
    logic           AXI_ARREADY;
    logic [3:0]     AXI_ARADDR;
    logic [2:0]     AXI_ARPROT;
    logic           AXI_RVALID;
    logic           AXI_RREADY;
    logic [31:0]    AXI_RDATA;
    logic [1:0]     AXI_RRESP;

    //uart signals
    logic           uart_rx;
    logic           uart_tx;
    // logic           cts_n; //flow control
    // logic           rts_n; //flow control
    logic           uart_rx_irq;      //interrupt
    logic           uart_tx_irq;      //interrupt
    logic           uart_rxfifo_irq;      //interrupt
    logic           uart_txfifo_irq;      //interrupt

    //create clocking block and connect uart transmission to driver
    clocking uart_driver_cb @(posedge clk);
        default input #1 output #1;
        output uart_tx;
    endclocking
    modport drv_if(clocking uart_driver_cb, input clk, input reset);

    //create clocking block and connect uart transmission to driver and monitor 
    // clocking uart_monitor_cb @(posedge clk);
    //     default input #1 output #1;
    //     output uart_in;
    // endclocking
    // modport mon(clocking uart_monitor_cb, input clk, input rst);

endinterface