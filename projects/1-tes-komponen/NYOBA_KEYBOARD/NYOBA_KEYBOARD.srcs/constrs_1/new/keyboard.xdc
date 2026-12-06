#  Clock signal 
set_property PACKAGE_PIN W5 [get_ports clk] 
set_property IOSTANDARD LVCMOS33 [get_ports clk] 
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk] 
 
# Reset button (center button) 
set_property PACKAGE_PIN U18 [get_ports reset] 
set_property IOSTANDARD LVCMOS33 [get_ports reset] 
 
# PS/2 Keyboard interface 
set_property PACKAGE_PIN C17 [get_ports PS2_CLK] 
set_property IOSTANDARD LVCMOS33 [get_ports PS2_CLK] 
set_property PULLUP true [get_ports PS2_CLK] 
 
set_property PACKAGE_PIN B17 [get_ports PS2_DATA] 
set_property IOSTANDARD LVCMOS33 [get_ports PS2_DATA] 
set_property PULLUP true [get_ports PS2_DATA] 
 
# 7-segment display segments 
set_property PACKAGE_PIN W7 [get_ports {seg[0]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}] 
set_property PACKAGE_PIN W6 [get_ports {seg[1]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}] 
set_property PACKAGE_PIN U8 [get_ports {seg[2]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}] 
set_property PACKAGE_PIN V8 [get_ports {seg[3]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}] 
set_property PACKAGE_PIN U5 [get_ports {seg[4]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}] 
set_property PACKAGE_PIN V5 [get_ports {seg[5]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}] 
set_property PACKAGE_PIN U7 [get_ports {seg[6]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}] 
 
# 7-segment display anodes 
set_property PACKAGE_PIN U2 [get_ports {an[0]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {an[0]}] 
set_property PACKAGE_PIN U4 [get_ports {an[1]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {an[1]}] 
set_property PACKAGE_PIN V4 [get_ports {an[2]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {an[2]}] 
set_property PACKAGE_PIN W4 [get_ports {an[3]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {an[3]}] 
 
# Input delays reset 
set_input_delay -clock [get_clocks sys_clk_pin] -min 0.000 [get_ports reset] 
set_input_delay -clock [get_clocks sys_clk_pin] -max 2.000 [get_ports reset] 
 
# Input delays PS2 
 set_input_delay -clock [get_clocks sys_clk_pin] -min 0.000 [get_ports PS2_CLK] 
 set_input_delay -clock [get_clocks sys_clk_pin] -max 5.000 [get_ports PS2_CLK] 
 set_input_delay -clock [get_clocks sys_clk_pin] -min 0.000 [get_ports PS2_DATA] 
 set_input_delay -clock [get_clocks sys_clk_pin] -max 5.000 [get_ports PS2_DATA] 
 
# Output delays for 7-segment display 
set_output_delay -clock [get_clocks sys_clk_pin] -min 0.000 [get_ports {seg[*]}] 
set_output_delay -clock [get_clocks sys_clk_pin] -max 3.000 [get_ports {seg[*]}] 
 
set_output_delay -clock [get_clocks sys_clk_pin] -min 0.000 [get_ports {an[*]}] 
set_output_delay -clock [get_clocks sys_clk_pin] -max 3.000 [get_ports {an[*]}] 
 
# Set False 
 set_false_path -to [get_ports {seg[*]}] 
 set_false_path -to [get_ports {an[*]}]
 