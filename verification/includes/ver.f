#included directories and defines for UVM
+incdir+$UVM_HOME
+define+UVM_NO_DPI
$UVM_HOME/uvm_pkg.sv

#included directories and compiled files for uart
+incdir+$REPO_ROOT/verification/tb
+incdir+$REPO_ROOT/verification/tests
+incdir+$REPO_ROOT/verification/uart/sv
$REPO_ROOT/verification/uart/sv/uart_if.sv
$REPO_ROOT/verification/uart/sv/uart_pkg.sv
$REPO_ROOT/verification/tb/testbench.sv