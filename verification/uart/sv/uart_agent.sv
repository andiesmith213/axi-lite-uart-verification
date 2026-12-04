
class uart_agent extends uvm_agent;
    `uvm_component_utils(uart_agent)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    uart_sequencer seqr;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        seqr = uart_sequencer::type_id::create("seqr", this);
    endfunction : build_phase

endclass