
class uart_agent extends uvm_agent;
    `uvm_component_utils(uart_agent)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    uart_sequencer seqr;
    uart_driver drv;
    uart_monitor mon;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        seqr = uart_sequencer::type_id::create("seqr", this);
        drv = uart_driver::type_id::create("drv", this);
        mon = uart_monitor::type_id::create("mon", this);
    endfunction : build_phase

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        //connect the driver to the sequencer through TLM
        drv.seq_item_port.connect(seqr.seq_item_export);
    endfunction : connect_phase

endclass