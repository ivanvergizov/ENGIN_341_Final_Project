# 125 MHz onboard clock
set_property -dict { PACKAGE_PIN L16 IOSTANDARD LVCMOS33 } [get_ports {CLK}]
create_clock -name SYS_CLK -period 8.000 -waveform {0.000 4.000} [get_ports {CLK}]

# Pushbuttons
set_property -dict { PACKAGE_PIN R18 IOSTANDARD LVCMOS33 } [get_ports {BTN[0]}]
set_property -dict { PACKAGE_PIN P16 IOSTANDARD LVCMOS33 } [get_ports {BTN[1]}]
set_property -dict { PACKAGE_PIN V16 IOSTANDARD LVCMOS33 } [get_ports {BTN[2]}]
set_property -dict { PACKAGE_PIN Y16 IOSTANDARD LVCMOS33 } [get_ports {BTN[3]}]

# Onboard switches
set_property -dict { PACKAGE_PIN G15 IOSTANDARD LVCMOS33 } [get_ports {SW[0]}]
set_property -dict { PACKAGE_PIN P15 IOSTANDARD LVCMOS33 } [get_ports {SW[1]}]
set_property -dict { PACKAGE_PIN W13 IOSTANDARD LVCMOS33 } [get_ports {SW[2]}]
set_property -dict { PACKAGE_PIN T16 IOSTANDARD LVCMOS33 } [get_ports {SW[3]}]

# Pmod switches JD
set_property -dict { PACKAGE_PIN R14 IOSTANDARD LVCMOS33 } [get_ports {B[0]}]
set_property -dict { PACKAGE_PIN P14 IOSTANDARD LVCMOS33 } [get_ports {B[1]}]
set_property -dict { PACKAGE_PIN T15 IOSTANDARD LVCMOS33 } [get_ports {B[2]}]
set_property -dict { PACKAGE_PIN T14 IOSTANDARD LVCMOS33 } [get_ports {B[3]}]

# Onboard LEDs
set_property -dict { PACKAGE_PIN M14 IOSTANDARD LVCMOS33 } [get_ports {LED[0]}]
set_property -dict { PACKAGE_PIN M15 IOSTANDARD LVCMOS33 } [get_ports {LED[1]}]
set_property -dict { PACKAGE_PIN G14 IOSTANDARD LVCMOS33 } [get_ports {LED[2]}]
set_property -dict { PACKAGE_PIN D18 IOSTANDARD LVCMOS33 } [get_ports {LED[3]}]

# PmodSSD J1: segments A, B, C, D
set_property -dict { PACKAGE_PIN T20 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[0]}]
set_property -dict { PACKAGE_PIN U20 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[1]}]
set_property -dict { PACKAGE_PIN V20 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[2]}]
set_property -dict { PACKAGE_PIN W20 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[3]}]

# PmodSSD J2: segments E, F, G and cathode
set_property -dict { PACKAGE_PIN V15 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[4]}]
set_property -dict { PACKAGE_PIN W15 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[5]}]
set_property -dict { PACKAGE_PIN T11 IOSTANDARD LVCMOS33 } [get_ports {SEG_OUT[6]}]
set_property -dict { PACKAGE_PIN T10 IOSTANDARD LVCMOS33 } [get_ports {CATHODE}]