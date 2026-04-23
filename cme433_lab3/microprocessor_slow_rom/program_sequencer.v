module program_sequencer (
input clk, sync_reset,
input NOPC8, NOPCF, NOPD8, NOPDF, // just in case inputs
input [7:0] from_ID, from_CU, // just in case inputs
input jmp, jmp_nz, dont_jmp,
input [3:0] jmp_addr,
output reg [7:0] pm_addr,
output reg [7:0] from_PS,
output reg [7:0] pc
);

reg [7:0] og_pm_addr;
reg [7:0] pm_addr_interrupt;
reg [7:0] pm_addr_simpleloop;


always @ (*)
from_PS = 8'H00;

// instatiate interrupt module
// interrupt_module im(
//     .clk(clk),
//     .sync_reset(sync_reset),
//     .og_pm_addr(og_pm_addr),
//     .interrupt_signal(from_ID[0]),
//     .interrupt_address(8'HF0),
//     .return_from_interrupt_signal(NOPDF),
//     .new_pm_addr(pm_addr_interrupt) // output
// );

// simple_nooverhead_loop loopModule (
//   .clk(clk),
//   .sync_reset(sync_reset),
//   .ld_loop_count(NOPCF),
//   .input_data(input_data),
//   .ld_loop_length(NOPC8),
//   .pc(pc),
//   .og_pm_addr(og_pm_addr),
//   .new_pm_addr(pm_addr_simpleloop), // output
//   .loop_length(loop_length_minus_1),
// );



/*************************************************
PC (PROGRAM COUNTER)
*************************************************/
always @ (posedge clk)
  pc = pm_addr;

/*************************************************
NEXT ADDRESS LOGIC (MODIFIED)
*************************************************/
always @ (*)
pm_addr = og_pm_addr; // normal operation


/*************************************************
NEXT ADDRESS LOGIC Original
*************************************************/
// {jpm_addr, 4'H0, }
always @ (*)
  if (sync_reset)
    og_pm_addr = 8'h00;
  else if (jmp || (jmp_nz && ~dont_jmp))
    og_pm_addr = {jmp_addr, 4'h0};
  else
    og_pm_addr = pc + 1'b1;


endmodule
