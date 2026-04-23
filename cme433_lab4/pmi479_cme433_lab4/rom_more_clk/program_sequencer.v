module program_sequencer (
input clk, sync_reset,
input NOPC8, NOPCF, NOPD8, NOPDF, // just in case inputs
input [7:0] from_ID, from_CU, // just in case inputs
input jmp, jmp_nz, dont_jmp,
input [3:0] jmp_addr,
output reg [7:0] pm_addr,
output reg [7:0] from_PS,
output reg [7:0] pc,
(* keep *) (* noprune *) output wire run
);

reg [7:0] og_pm_addr;
(* keep *) (* noprune *) reg [1:0] pc_count; // 2-bit counter


always @ (*)
from_PS = 8'H00;

/*************************************************
PC_COUNT COUNTER (2-bit counter, counts up by 1)
*************************************************/
always @ (posedge clk)
  if (sync_reset)
    pc_count <= 2'b00;
  else
    pc_count <= pc_count + 1'b1;

/*************************************************
RUN OUTPUT (high when pc_count is 2)
*************************************************/
assign run = (pc_count == 2'd2);


/*************************************************
PC (PROGRAM COUNTER)
*************************************************/
always @ (posedge clk)
  pc = pm_addr;

/*************************************************
NEXT ADDRESS LOGIC (MODIFIED)
*************************************************/
always @ (*)
  if (sync_reset)
    pm_addr = 8'h00;
  else if (pc_count == 2'd3)
    pm_addr = og_pm_addr; // normal operation
  else
    pm_addr = pc;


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
