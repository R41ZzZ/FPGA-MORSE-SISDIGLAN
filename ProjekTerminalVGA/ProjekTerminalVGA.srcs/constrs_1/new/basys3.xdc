# File Constraints untuk Proyek Terminal VGA + Keyboard
# Papan: Basys 3

#====================================================
# Clock & Reset
#====================================================
# Sistem Clock 100MHz
set_property PACKAGE_PIN W5 [get_ports clk_100mhz]
set_property IOSTANDARD LVCMOS33 [get_ports clk_100mhz]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} [get_ports clk_100mhz]

# Tombol Reset (Gunakan BTNC - Tombol Tengah)
set_property PACKAGE_PIN U18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

#====================================================
# Keyboard PS/2 (Asumsi Pmod JA)
# PENTING: Colokkan Pmod PS/2 Anda ke port JA
#====================================================
# JA1 (Pin C17) = ps2_clk_in
# JA2 (Pin D18) = ps2_data_in
set_property PACKAGE_PIN C17 [get_ports ps2_clk_in]
set_property IOSTANDARD LVCMOS33 [get_ports ps2_clk_in]
set_property PULLUP true [get_ports ps2_clk_in]
set_property PACKAGE_PIN D18 [get_ports ps2_data_in]
set_property IOSTANDARD LVCMOS33 [get_ports ps2_data_in]
set_property PULLUP true [get_ports ps2_data_in]

#====================================================
# Konektor VGA
#====================================================
## Sinyal Warna Merah (4-bit)
set_property PACKAGE_PIN G19 [get_ports {vga_r[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[0]}]
set_property PACKAGE_PIN H19 [get_ports {vga_r[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[1]}]
set_property PACKAGE_PIN J19 [get_ports {vga_r[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[2]}]
set_property PACKAGE_PIN K19 [get_ports {vga_r[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_r[3]}]

## Sinyal Warna Hijau (4-bit)
set_property PACKAGE_PIN H17 [get_ports {vga_g[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[0]}]
set_property PACKAGE_PIN H18 [get_ports {vga_g[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[1]}]
set_property PACKAGE_PIN J18 [get_ports {vga_g[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[2]}]
set_property PACKAGE_PIN K18 [get_ports {vga_g[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_g[3]}]

## Sinyal Warna Biru (4-bit)
set_property PACKAGE_PIN D17 [get_ports {vga_b[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[0]}]
set_property PACKAGE_PIN H16 [get_ports {vga_b[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[1]}]
set_property PACKAGE_PIN J16 [get_ports {vga_b[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[2]}]
set_property PACKAGE_PIN K16 [get_ports {vga_b[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {vga_b[3]}]

## Sinyal Sinkronisasi (HSync dan VSync)
set_property PACKAGE_PIN P19 [get_ports vga_hs]
set_property IOSTANDARD LVCMOS33 [get_ports vga_hs]
set_property PACKAGE_PIN R19 [get_ports vga_vs]
set_property IOSTANDARD LVCMOS33 [get_ports vga_vs]