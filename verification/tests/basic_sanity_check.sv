//Runs one basic sequence through the design to check connectivity
class basic_sanity_check extends base_test;

    `uvm_component_utils(basic_sanity_check)

    function new(string name = "basic_sanity_check", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    //create handle to sequence and build sequence (environment built in base test)
    uart_sequence seq;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        seq = uart_sequence::type_id::create("seq");
    endfunction : build_phase

    //run sequence on sequencer
    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
            seq.start(env.agent.seqr);
        phase.drop_objection(this);
    endtask : run_phase

endclass