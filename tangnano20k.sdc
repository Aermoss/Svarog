create_clock -name sys_clk -period 10.989 [get_nets {sys_clk}]
create_clock -name pixel_clk -period 25.025 [get_nets {pixel_clk}]
set_clock_groups -asynchronous -group [get_clocks {sys_clk}] -group [get_clocks {pixel_clk}]
