
class uart_monitor extends uvm_sequencer #(uart_packet);

    //create handle to uart interface
    virtual uart_if vif;

    `uvm_component_utils(uart_monitor)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    //build monitor
    function build_phase(uvm_phase phase);
        super.build_phase(phase);

        //check connection to vif
        if(!uvm_config_db#(virtual uart_if)::get(this, "", "vif", vif)) `uvm_fatal("NOVIF", "connection of monitor to virtual interface failed");
    endfunction : build_phase

endclass