module program_sequencer (
input clk, sync_reset,
input NOPC8, NOPCF, NOPD8, NOPDF, // just in case inputs
input [7:0] from_ID, from_CU, // just in case inputs
input jmp, jmp_nz, dont_jmp,
input [3:0] jmp_addr,
output reg [7:0] from_PS,
output reg [7:0] pc,
output wire hold_out,
(* keep *) (* noprune *) output wire [2:0] cache_wroffset,
(* keep *) (* noprune *) output wire [2:0] cache_rdoffset,
(* keep *) (* noprune *) output wire cache_wren,
(* keep *) (* noprune *) output reg [7:0] rom_address,
// New for Lab 5.
(* keep *) (* noprune *) output wire [1:0] cache_wrline, cache_rdline
);

(* keep *) (* noprune *) reg [7:0] og_pm_addr;
(* keep *) (* noprune *) reg [7:0] pm_addr;
(* keep *) (* noprune *) reg start_hold;
(* keep *) (* noprune *) wire end_hold;
(* keep *) (* noprune *) reg hold;
(* keep *) (* noprune *) reg [2:0] hold_count;
(* keep *) (* noprune *) reg sync_reset_1;
(* keep *) (* noprune *) reg reset_1shot;

// Lab 5:
(* keep *) (* noprune *) reg [2:0] tagId [3:0]; // [cacheLine][the tag]
(* keep *) (* noprune *) reg valid [3:0]; // [cacheLine]

integer i;


always @ (*)
from_PS = 8'H00;


/******************************
LAB5
TAGID LOGIC
******************************/
always @(posedge clk) begin
  if (reset_1shot) begin
    for (i = 0; i < 4; i = i + 1)
      tagId[i] <= 3'b000;
  end
  else if (start_hold) begin
    tagId[pm_addr[4:3]] <= pm_addr[7:5];
  end
  else begin
    for (i = 0; i < 4; i = i + 1)
      tagId[i] <= tagId[i];
  end
end

/******************************
LAB5
VALID LOGIC
******************************/
always @(posedge clk) begin
  if (reset_1shot) begin
    for (i = 0; i < 4; i = i + 1)
      valid[i] <= 1'b0;
  end
  else if (end_hold) begin
    valid[pm_addr[4:3]] <= 1'b1;
  end
  else begin
    for (i = 0; i < 4; i = i + 1)
      valid[i] <= valid[i];
  end
end

/*************************************************
CACHE OUTPUT CONNECTIONS
*************************************************/
assign cache_wroffset = hold_count;
assign cache_rdoffset = pm_addr[2:0];
assign cache_wren = hold;
assign cache_wrline = pc[4:3];
assign cache_rdline = pm_addr[4:3];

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
always @(*) begin
  if (reset_1shot)
    start_hold = 1'b1;
  else if (tagId[cache_rdline] != pm_addr[7:5] || (~(valid[cache_rdline]) && ~hold)) // cache miss
    start_hold = 1'b1;
  else
    start_hold = 1'b0;
end

assign end_hold = (hold && (hold_count == 3'd7));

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
    hold_count <= 3'd0;
  else if (hold)
    hold_count <= hold_count + 1'b1;
  else
    hold_count <= hold_count;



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
  else if (start_hold)
    rom_address = {pm_addr[7:3], 3'd0};
  else if (sync_reset)
    rom_address = {5'd0, hold_count + 3'd1};
  else
    rom_address = {tagId[cache_wrline], cache_wrline, hold_count + 3'd1};
end

endmodule
