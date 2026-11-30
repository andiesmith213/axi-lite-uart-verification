
class base_test extends uvm_test;
    `uvm_component_utils(base_test)

    //constructor method
    function new(string name = "base_test", uvm_component parent);
        super.new(name, parent);
    endfunction

endclass