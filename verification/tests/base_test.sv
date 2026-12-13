
class base_test extends uvm_test;

    //instantiate and build the uvm environment
    uart_env env;

    `uvm_component_utils(base_test)

    //constructor method
    function new(string name = "base_test", uvm_component parent = uvm_root::get());
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = uart_env::type_id::create("env", this);

        //enable transaction recording
        uvm_config_int::set(this, "*", "recording_detail", 1);
    endfunction : build_phase

    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
    endfunction : end_of_elaboration_phase

endclass