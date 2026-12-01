#!/bin/bash

verilator --binary --top-module testbench \
    -Wno-fatal -j 2 \
    -f $REPO_ROOT/verification/includes/uvm.f \
    -f $REPO_ROOT/verification/includes/ver.f 
#     -f $REPO_ROOT/verification/includes/rtl.f \   #do not include rtl until interfaces are created to save build time
    # --timing --trace-vcd #NOTE: this slows down the build significantly

./obj_dir/Vtestbench \
  +UVM_TESTNAME=base_test
#   +UVM_VERBOSITY=UVM_LOW
