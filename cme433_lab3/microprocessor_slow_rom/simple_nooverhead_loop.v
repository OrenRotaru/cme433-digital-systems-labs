module simple_nooverhead_loop (
input clk, sync_reset,
input ld_loop_count,
input [3:0] input_data,
input ld_loop_length,
input [7:0] pc,
input [7:0] pm_addr,


output reg [7:0] new_pm_addr,

output reg [3:0] loop_length,
output reg [7:0] start_addr,
output reg [3:0] loop_count

);

reg [7:0] end_addr;
reg jump_to_start_addr, loop_count_neq_0;

always @ (*)
end_addr = start_addr + loop_length;

always @ (*)
if (loop_count != 4'b0)
    loop_count_neq_0 = 1'b1;
else
    loop_count_neq_0 = 1'b0;

always @ (*)
jump_to_start_addr = (pc == end_addr) && loop_count_neq_0; 

// Logic for loop_count
always @ (posedge clk)
if (sync_reset == 1'b1)
    loop_count <= 4'b0;
else if (( ld_loop_count == 1'b1) || (jump_to_start_addr == 1'b1))
    if (jump_to_start_addr == 1'b1)
        loop_count <= loop_count - 1'b1;
    else
        loop_count <= input_data;
else
    loop_count <= loop_count;

// Logic for loop_length
always @ (posedge clk)
if (sync_reset == 1'b1)
    loop_length <= 4'b0;
else if (ld_loop_length == 1'b1)
    loop_length <= input_data;
else
    loop_length <= loop_length;

// Logic for start_addr
always @ (posedge clk)
if (sync_reset == 1'b1)
    start_addr <= 8'h00;
else if (ld_loop_count == 1'b1)
    start_addr <= pm_addr;
else
    start_addr <= start_addr;

// Logic for new_pm_addr
always @ (*)
if (sync_reset == 1'b1)
    new_pm_addr = 8'h00;
else if (jump_to_start_addr == 1'b1)
    new_pm_addr = start_addr;
else
    new_pm_addr = pm_addr;


endmodule
