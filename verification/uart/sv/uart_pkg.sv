
package uart_pkg;

    //import UVM packages and macros
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    `include "uart_packet.sv"
    `include "uart_sequence.sv"
    `include "uart_sequencer.sv"
    `include "uart_driver.sv"
    `include "uart_monitor.sv"
    `include "uart_agent.sv"
    `include "uart_env.sv"

endpackage