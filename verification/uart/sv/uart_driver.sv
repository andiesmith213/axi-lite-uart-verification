
class uart_driver extends uvm_driver #(uart_packet);

    `uvm_component_utils(uart_driver)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

endclass