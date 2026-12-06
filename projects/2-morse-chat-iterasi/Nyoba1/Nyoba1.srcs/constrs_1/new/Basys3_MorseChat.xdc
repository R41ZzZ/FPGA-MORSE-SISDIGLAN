## Clock 100 MHz
set_property PACKAGE_PIN W5 [get_ports clk]                
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 [get_ports clk]

## Tombol Reset (BTNC - Tombol Tengah)
set_property PACKAGE_PIN U18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## PS/2 Keyboard
set_property PACKAGE_PIN C17 [get_ports ps2_clk]            
set_property IOSTANDARD LVCMOS33 [get_ports ps2_clk]
set_property PACKAGE_PIN B17 [get_ports ps2_data]            
set_property IOSTANDARD LVCMOS33 [get_ports ps2_data]

## Bagian untuk btn_mode dan btn_user (D19, E19) telah DIHAPUS
## karena port tersebut sudah tidak ada di VHDL.

## --------------------------------------------------------------------
## VGA Connector - Berdasarkan file PDF 25. VGA.pdf 
## --------------------------------------------------------------------
## VGA HSYNC & VSYNC
set_property PACKAGE_PIN P19 [get_ports hsync]                
set_property IOSTANDARD LVCMOS33 [get_ports hsync]
set_property PACKAGE_PIN R19 [get_ports vsync]                
set_property IOSTANDARD LVCMOS33 [get_ports vsync]

## VGA Red (4 bits) - Mencocokkan 'vga_r' dengan pin 'red' di PDF
set_property PACKAGE_PIN G19 [get_ports {vga_r[0]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[0]}]
set_property PACKAGE_PIN H19 [get_ports {vga_r[1]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[1]}]
set_property PACKAGE_PIN J19 [get_ports {vga_r[2]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[2]}]
set_property PACKAGE_PIN N19 [get_ports {vga_r[3]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[3]}]

## VGA Green (4 bits) - Mencocokkan 'vga_g' dengan pin 'green' di PDF
set_property PACKAGE_PIN J17 [get_ports {vga_g[0]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[0]}]
set_property PACKAGE_PIN H17 [get_ports {vga_g[1]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[1]}]
set_property PACKAGE_PIN G17 [get_ports {vga_g[2]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[2]}]
set_property PACKAGE_PIN D17 [get_ports {vga_g[3]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[3]}]

## VGA Blue (4 bits) - Mencocokkan 'vga_b' dengan pin 'blue' di PDF
set_property PACKAGE_PIN N18 [get_ports {vga_b[0]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[0]}]
set_property PACKAGE_PIN L18 [get_ports {vga_b[1]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[1]}]
set_property PACKAGE_PIN K18 [get_ports {vga_b[2]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[2]}]
set_property PACKAGE_PIN J18 [get_ports {vga_b[3]}]            
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[3]}]