module program_sequencer (
    input clk,
    sync_reset,
    input NOPC8,
    NOPCF,
    NOPD8,
    NOPDF,  // just in case inputs
    input [7:0] from_ID,
    from_CU,  // just in case inputs
    input jmp,
    jmp_nz,
    dont_jmp,
    input [3:0] jmp_addr,
    output reg [7:0] from_PS,
    output reg [7:0] pc,
    output wire hold_out,
    (* keep *) (* noprune *) output wire [2:0] cache_wroffset,
    (* keep *) (* noprune *) output wire [2:0] cache_rdoffset,
    (* keep *) (* noprune *) output wire cache_wren,
    (* keep *) (* noprune *) output reg [7:0] rom_address,
    (* keep *) (* noprune *) output wire [0:0] cache_wrline,
    cache_rdline,
    (* keep *) (* noprune *) output wire cache_rdentry,
    cache_wrentry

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
  (* keep *) (* noprune *) reg [3:0] tagId[0:1][0:1];
  (* keep *) (* noprune *) reg valid[0:1][0:1];
  (* keep *) (* noprune *) reg lastused[0:1];
  (* keep *) (* noprune *) reg currdentry;

  integer i;
  integer j;


  always @(*) from_PS = 8'H00;

  /*************************************************
CURRDEENTRY LOGIC
*************************************************/
  always @(*) begin
    if (pm_addr[3] == 1'b0) begin
      if (tagId[0][0] == pm_addr[7:4]) currdentry = 1'b0;
      else currdentry = 1'b1;
    end else begin
      if (tagId[1][0] == pm_addr[7:4]) currdentry = 1'b0;
      else currdentry = 1'b1;
    end
  end

  /*************************************************
LASTUSED LOGIC
*************************************************/
  always @(posedge clk) begin
    if (reset_1shot == 1'b1) lastused[0] <= 1'b1;
    else if (pm_addr[3] == 1'b0 && hold == 1'b0 && start_hold == 1'b0) lastused[0] <= currdentry;
    else if (pm_addr[3] == 1'b0 && end_hold == 1'b1) lastused[0] <= ~lastused[0];
    else lastused[0] <= lastused[0];
  end

  always @(posedge clk) begin
    if (reset_1shot == 1'b1) lastused[1] <= 1'b1;
    else if (pm_addr[3] == 1'b1 && hold == 1'b0 && start_hold == 1'b0) lastused[1] <= currdentry;
    else if (pm_addr[3] == 1'b1 && end_hold == 1'b1) lastused[1] <= ~lastused[1];
    else lastused[1] <= lastused[1];
  end

  /******************************
LAB5
TAGID LOGIC
******************************/
  always @(posedge clk) begin
    if (reset_1shot == 1'b1) begin
      tagId[0][0] <= 4'd0;
      tagId[0][1] <= 4'd0;
      tagId[1][0] <= 4'd0;
      tagId[1][1] <= 4'd0;
    end else if (start_hold == 1'b1) begin
      tagId[pm_addr[3]][~lastused[pm_addr[3]]] <= pm_addr[7:4];
    end else begin
      tagId[0][0] <= tagId[0][0];
      tagId[0][1] <= tagId[0][1];
      tagId[1][0] <= tagId[1][0];
      tagId[1][1] <= tagId[1][1];
    end
  end

  /******************************
LAB5
VALID LOGIC
******************************/
  always @(posedge clk) begin
    if (reset_1shot == 1'b1) begin
      valid[0][0] <= 1'b0;
      valid[0][1] <= 1'b0;
      valid[1][0] <= 1'b0;
      valid[1][1] <= 1'b0;
    end else if (end_hold == 1'b1) begin
      valid[pm_addr[3]][~lastused[pm_addr[3]]] <= 1'b1;
    end else begin
      valid[0][0] <= valid[0][0];
      valid[0][1] <= valid[0][1];
      valid[1][0] <= valid[1][0];
      valid[1][1] <= valid[1][1];
    end
  end

  /*************************************************
CACHE OUTPUT CONNECTIONS
*************************************************/
  assign cache_wroffset = hold_count;
  assign cache_rdoffset = pm_addr[2:0];
  assign cache_wren = hold;
  assign cache_wrline = pc[3:3];
  assign cache_rdline = pm_addr[3:3];
  assign cache_rdentry = currdentry;
  assign cache_wrentry = ~lastused[pm_addr[3]];

  /*************************************************
RESET_1SHOT LOGIC
*************************************************/
  always @(posedge clk) sync_reset_1 <= sync_reset;

  always @(posedge clk) reset_1shot <= sync_reset & ~sync_reset_1;

  /*************************************************
HOLD LOGIC
*************************************************/
  always @(*) begin
    if (reset_1shot) start_hold = 1'b1;
    else if (tagId[pm_addr[3]][currdentry] != pm_addr[7:4] || valid[pm_addr[3]][currdentry] == 1'b0 && hold == 1'b0)
      start_hold = 1'b1;
    else start_hold = 1'b0;
  end

  assign end_hold = (hold && (hold_count == 3'd7));

  assign hold_out = (start_hold | hold) & ~end_hold;

  always @(posedge clk) begin
    if (start_hold) hold <= 1'b1;
    else if (end_hold) hold <= 1'b0;
    else hold <= hold;
  end

  always @(posedge clk)
    if (reset_1shot) hold_count <= 3'd0;
    else if (hold) hold_count <= hold_count + 1'b1;
    else hold_count <= hold_count;



  /*************************************************
PC (PROGRAM COUNTER)
*************************************************/
  always @(posedge clk) pc <= pm_addr;

  /*************************************************
NEXT ADDRESS LOGIC (MODIFIED)
*************************************************/
  always @(*)
    if (sync_reset) pm_addr = 8'h00;
    else if (hold) pm_addr = pc;
    else pm_addr = og_pm_addr;


  /*************************************************
NEXT ADDRESS LOGIC Original
*************************************************/
  // {jpm_addr, 4'H0, }
  always @(*)
    if (sync_reset) og_pm_addr = 8'h00;
    else if (jmp || (jmp_nz && ~dont_jmp)) og_pm_addr = {jmp_addr, 4'h0};
    else og_pm_addr = pc + 1'b1;

  /*************************************************
ROM ADDRESS LOGIC
*************************************************/
  always @(*) begin
    if (reset_1shot) rom_address = 8'd0;
    else if (start_hold) rom_address = {pm_addr[7:3], 3'd0};
    else if (sync_reset) rom_address = {5'd0, hold_count + 3'd1};
    else rom_address = {tagId[pc[3]][~lastused[pc[3]]], pc[3], hold_count + 3'd1};
  end

endmodule
