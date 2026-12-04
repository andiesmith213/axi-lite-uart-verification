
class uart_sequence extends uvm_sequence #(uart_packet);
    
    `uvm_object_utils(uart_sequence)

    function new(string name = "uart_sequence");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_do(req)
    endtask

endclass