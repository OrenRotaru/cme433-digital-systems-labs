module program_sequencer (
input clk, sync_reset,
input NOPC8, NOPCF, NOPD8, NOPDF, // just in case inputs
input [7:0] from_ID, from_CU, // just in case inputs
input jmp, jmp_nz, dont_jmp,
input [3:0] jmp_addr,
output reg [7:0] from_PS,
output reg [7:0] pc,
output wire hold_out,
(* keep *) (* noprune *) output wire [4:0] cache_wroffset,
(* keep *) (* noprune *) output wire [4:0] cache_rdoffset,
(* keep *) (* noprune *) output wire cache_wren,
(* keep *) (* noprune *) output reg [7:0] rom_address
);

(* keep *) (* noprune *) reg [7:0] og_pm_addr;
(* keep *) (* noprune *) reg [7:0] pm_addr;
(* keep *) (* noprune *) wire start_hold, end_hold;
(* keep *) (* noprune *) reg hold;
(* keep *) (* noprune *) reg [6:0] hold_count;
(* keep *) (* noprune *) reg sync_reset_1;
(* keep *) (* noprune *) reg reset_1shot;
(* keep *) (* noprune *) reg [1:0] pc_count;
(* keep *) (* noprune *) wire run;


always @ (*)
from_PS = 8'H00;

/*************************************************
CACHE OUTPUT CONNECTIONS
*************************************************/
assign run = (pc_count == 2'd3);
assign cache_wroffset = hold_count[6:2];
assign cache_rdoffset = pm_addr[4:0];
assign cache_wren = hold && run;

/*************************************************
RESET_1SHOT LOGIC
*************************************************/
always @(posedge clk)
  sync_reset_1 <= sync_reset;

always @(posedge clk)
  reset_1shot <= sync_reset & ~sync_reset_1;

/*************************************************
HOLD LOGIC
*************************************************/
assign start_hold = (pc[7:5] != pm_addr[7:5]) || reset_1shot;

assign end_hold = (hold && (hold_count == 7'd127));

assign hold_out = (start_hold | hold) & ~end_hold;

always @(posedge clk) begin
  if (start_hold)
    hold <= 1'b1;
  else if (end_hold)
    hold <= 1'b0;
  else
    hold <= hold;
end

always @ (posedge clk)
  if (reset_1shot)
    hold_count <= 7'd0;
  else if (hold)
    hold_count <= hold_count + 1'b1;
  else
    hold_count <= hold_count;

/*************************************************
PC_COUNT LOGIC
*************************************************/
always @ (posedge clk)
  if (reset_1shot)
    pc_count <= 2'd0;
  else if (hold)
    pc_count <= pc_count + 1'b1;
  else
    pc_count <= pc_count;


/*************************************************
PC (PROGRAM COUNTER)
*************************************************/
always @ (posedge clk)
  pc <= pm_addr;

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

/*************************************************
ROM ADDRESS LOGIC
*************************************************/
always @ (*) begin
  if (reset_1shot)
    rom_address = 8'd0;
  else if (sync_reset)
    rom_address = {3'd0, hold_count[6:2]};
  else
    rom_address = {pc[7:5], hold_count[6:2]};
end

endmodule
