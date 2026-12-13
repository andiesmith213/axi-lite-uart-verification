#!/bin/bash

verilator --binary --top-module testbench -f $REPO_ROOT/verification/includes/rtl.f -f $REPO_ROOT/verification/includes/ver.f -Wno-fatal -j 2 
    
#     -f $REPO_ROOT/verification/includes/rtl.f \   #do not include rtl until interfaces are created to save build time
    # --timing --trace-vcd #NOTE: this slows down the build significantly
    # -f $REPO_ROOT/verification/includes/uvm.f \

./obj_dir/Vtestbench \
  +UVM_TESTNAME=$1
#   +UVM_VERBOSITY=UVM_FULL
