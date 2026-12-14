
class uart_driver extends uvm_driver #(uart_packet);

    //create handle to vif to drive uart packets into DUT
    virtual uart_if vif;

    `uvm_component_utils(uart_driver)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function build_phase(uvm_phase phase);
        super.build_phase(phase);
        //check that the vif has the driver connected
        if(!uvm_config_db#(virtual uart_if)::get(this, "", "vif", vif)) `uvm_fatal("NOVIF", "connection to driver virtual interface failed");
    endfunction : build_phase

    task run_phase(uvm_phase phase);
        forever begin
            fork 
                begin
                    //drive uart transmission line high upon reset
                    @(posedge vif.reset) vif.drv_if.uart_driver_cb.uart_tx <= 1'b1;
                end
            begin
                seq_item_port.get_next_item(req);
                drive_uart_tx();
                seq_item_port.item_done();
            end
            join_any
        end
    endtask

    virtual task drive_uart_tx();
        //print req to show what's being transmitted
        req.print();
        
        //start bit
        @(posedge vif.clk) vif.drv_if.uart_driver_cb.uart_tx <= 1'b0;   
        //transmit data starting with bit 0
        for(int i = 0; i <= 8; i++) begin
            @(posedge vif.clk);
            vif.drv_if.uart_driver_cb.uart_tx <= req.data[i];
        end
        //follow data transmission with parity
        @(posedge vif.clk) vif.drv_if.uart_driver_cb.uart_tx <= req.parity_bit;   
        //stop bit
        @(posedge vif.clk) vif.drv_if.uart_driver_cb.uart_tx <= 1'b1;   
    endtask

endclass