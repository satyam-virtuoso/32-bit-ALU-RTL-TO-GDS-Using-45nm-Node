create_clock -name clk -period 10 [get_ports clk]

set_clock_uncertainty 0.2 [get_clocks clk]

set_input_delay 2 -clock clk [get_ports {A[*] B[*] Opcode[*]}]

set_output_delay 2 -clock clk [get_ports {result[*] carry}]

set_input_transition 0.2 [get_ports {A[*] B[*] Opcode[*] clk}]

set_load 0.1 [get_ports {result[*] carry}]

