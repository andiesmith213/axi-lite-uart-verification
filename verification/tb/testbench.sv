
class testbench extends uvm_env;
    `uvm_component_utils(testbench)
    
    uart_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = uart_env::type_id::create("env", this);
    endfunction : build_phase

endclass