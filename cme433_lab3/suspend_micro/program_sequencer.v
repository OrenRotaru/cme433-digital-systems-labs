module program_sequencer (
input clk, sync_reset,
input NOPC8, NOPCF, NOPD8, NOPDF, // just in case inputs
input [7:0] from_ID, from_CU, // just in case inputs
input jmp, jmp_nz, dont_jmp,
input [3:0] jmp_addr,
output reg [7:0] pm_addr,
output reg [7:0] from_PS,
output reg [7:0] pc,
output reg hold_out
);

reg [7:0] og_pm_addr;
reg start_hold, end_hold, hold;
reg [4:0] hold_count;


always @ (*)
from_PS = 8'H00;

/*************************************************
HOLD LOGIC
*************************************************/
always @(*)
  if (pc[7:5] != pm_addr[7:5])
    start_hold = 1'b1;
  else
    start_hold = 1'b0;

always @(*)
  if (hold && (hold_count == 5'd31))
    end_hold = 1'b1;
  else
    end_hold = 1'b0;

always @(*)
  hold_out = (start_hold | hold) & ~end_hold;

always @(posedge clk) begin
  if (sync_reset)
    hold <= 1'b0;
  else if (start_hold)
    hold <= 1'b1;
  else if (end_hold)
    hold <= 1'b0;
  else
    hold <= hold;
end

always @ (posedge clk)
  if (sync_reset)
    hold_count <= 5'd0;
  else if (hold)
    hold_count <= hold_count + 1'b1;
  else
    hold_count <= hold_count;



/*************************************************
PC (PROGRAM COUNTER)
*************************************************/
always @ (posedge clk)
  pc = pm_addr;

/*************************************************
NEXT ADDRESS LOGIC (MODIFIED)
*************************************************/
always @ (*)
  if (hold)
    pm_addr = pc;
  else
    pm_addr = og_pm_addr;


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
