# ALU flow pipe cleaner
source "helpers.tcl"
source "flow_helpers.tcl"
source "Nangate45.vars"

set design "ALU"
set top_module "ALU"
set synth_verilog "ALU_netlist.v"
set sdc_file "ALU.sdc"
#set die_area {0 0 100.13 100.8}
set die_area {0 0 82.13 110.8}
#set core_area {10.07 11.2 90.25 91}
set core_area {10.07 11.2 70.25 101}

source -echo "flow.tcl"

