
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

endclass