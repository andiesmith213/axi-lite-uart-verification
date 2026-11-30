#!/bin/bash

# verilator --binary --top-module testbench \
#     -Wno-fatal -j 2 \
#     -f $REPO_ROOT/verification/includes/rtl.f \
#     -f $REPO_ROOT/verification/includes/uvm.f \
#     -f $REPO_ROOT/verification/includes/ver.f 
    # --timing --trace-vcd #NOTE: this slows down the build significantly

verilator -Wno-fatal --binary -j 2 --top-module testbench \
    +incdir+$UVM_HOME +define+UVM_NO_DPI +incdir+$(pwd) \
    $UVM_HOME/uvm_pkg.sv $REPO_ROOT/verification/tb/testbench.sv

# ./verification/tb/obj_dir/Vtestbench \
#   +UVM_TESTNAME=basic_sanity_check \
#   +UVM_VERBOSITY=UVM_LOW
