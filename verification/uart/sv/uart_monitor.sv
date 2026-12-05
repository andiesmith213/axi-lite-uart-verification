
class uart_monitor extends uvm_sequencer #(uart_packet);

    `uvm_component_utils(uart_monitor)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

endclass