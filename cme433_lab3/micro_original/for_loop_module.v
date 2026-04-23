module for_loop_module (
input clk, sync_reset,
input ld_index,
input ld_loop_length,
input ld_increment,
input ld_limit,
input [3:0] input_data,
input [7:0] pc,
input [7:0] og_pm_addr,


output reg [7:0] new_pm_addr,

output reg [3:0] loop_length,
output reg [7:0] start_addr,
output reg [3:0] index,
output reg [3:0] increment,
output reg [3:0] limit
);

reg [7:0] end_addr;
reg jump_to_start_addr, loop_count_neq_0, last_inst_in_loop, re_enter_loop;
reg in_the_loop;

// Logic for in_the_loop
/////////////////////////////////////////////////////
always @ (posedge clk)
if (sync_reset == 1'b1)
    in_the_loop <= 1'b0;
else if (ld_index || (last_inst_in_loop && !(in_the_loop && (index < limit))))
    in_the_loop <= ld_index;
else
    in_the_loop <= in_the_loop;

// Logic for index
/////////////////////////////////////////////////////
always @ (posedge clk)
if (sync_reset == 1'b1)
    index <= 4'b0;
else if (ld_index || re_enter_loop)
    if (re_enter_loop == 1'b1)
        index <= increment + index;
    else
        index <= input_data;
else
    index <= index;

// Logic for increment
/////////////////////////////////////////////////////
always @ (posedge clk)
if (sync_reset == 1'b1)
    increment <= 4'b0;
else if (ld_increment)
    increment <= input_data;
else
    increment <= increment;

// Logic for limit
/////////////////////////////////////////////////////
always @ (posedge clk)
if (sync_reset == 1'b1)
    limit <= 4'b0;
else if (ld_limit)
    limit <= input_data;
else
    limit <= limit;


always @ (*)
last_inst_in_loop = (pc == end_addr);

always @ (*)
re_enter_loop = (last_inst_in_loop && (in_the_loop && (index < limit)));

// Logic for loop_length
/////////////////////////////////////////////////////
always @ (posedge clk)
if (sync_reset == 1'b1)
    loop_length <= 4'b0;
else if (ld_loop_length == 1'b1)
    loop_length <= input_data;
else
    loop_length <= loop_length;

// Logic for end_addr
/////////////////////////////////////////////////////
always @ (*)
end_addr = start_addr + loop_length;


always @ (*)
jump_to_start_addr = re_enter_loop; 


// Logic for start_addr
always @ (posedge clk)
if (sync_reset == 1'b1)
    start_addr <= 8'h00;
else if (ld_index == 1'b1)
    start_addr <= og_pm_addr;
else
    start_addr <= start_addr;

// Logic for new_pm_addr
always @ (*)
if (sync_reset == 1'b1)
    new_pm_addr = 8'h00;
else if (jump_to_start_addr == 1'b1)
    new_pm_addr = start_addr;
else
    new_pm_addr = og_pm_addr;


endmodule
