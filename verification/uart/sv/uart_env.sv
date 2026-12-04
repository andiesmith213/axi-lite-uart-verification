
class uart_env extends uvm_env;

    `uvm_component_utils(uart_env)

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    uart_agent agent;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        agent = uart_agent::type_id::create("agent", this);
    endfunction : build_phase

endclass