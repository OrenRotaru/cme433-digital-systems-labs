module microprocessor (
    input clk,
    reset,
    input [3:0] i_pins,
    output wire [3:0] o_reg,
    output wire [7:0] pm_address,pm_data,pc,
    output wire [7:0] ir,from_ID,from_PS,
    output wire [8:0] reg_enables,
    output wire NOPC8,NOPCF,NOPD8,NOPDF,
    output wire [7:0] from_CU,
    output wire [3:0] x0,x1,y0,y1,m,r,i,
    output wire zero_flag,
    output wire hold_out,
    output reg sync_reset,
    // Cache-related
    (* keep *) (* noprune *) output wire [2:0] cache_wroffset,
    (* keep *) (* noprune *) output wire [2:0] cache_rdoffset,
    (* keep *) (* noprune *) output wire cache_wren,
    (* keep *) (* noprune *) output wire [7:0] rom_address,
    (* keep *) (* noprune *) output wire [7:0] cache_q,
    (* keep *) (* noprune *) output wire [0:0] cache_wrline,
    (* keep *) (* noprune *) output wire [0:0] cache_rdline,
    (* keep *) (* noprune *) output wire cache_rdentry,
    (* keep *) (* noprune *) output wire cache_wrentry
);

  wire jump, conditional_jump, i_mux_select, y_reg_select, x_reg_select;
  wire [3:0] LS_nibble_ir, source_select, data_bus, dm;

  (* keep *) (* noprune *) reg [7:0] next_instr_logic;

  always @(*)
    if (hold_out) next_instr_logic = 8'hC8;
    else next_instr_logic = cache_q;

  assign pm_address = rom_address;

  /*************************************************
MAKE SYNC_RESET
*************************************************/
  always @(posedge clk) sync_reset = reset;

  /*************************************************
INSTATIATIONS
*************************************************/

  cache_set_assoc cache_inst (
      .clk(clk),
      .data(pm_data),
      .rdline(cache_rdline),
      .rdoffset(cache_rdoffset),
      .rdentry(cache_rdentry),
      .wrline(cache_wrline),
      .wroffset(cache_wroffset),
      .wrentry(cache_wrentry),
      .wren(cache_wren),
      .q(cache_q)
  );


  program_memory prog_mem (
      .clock(~clk),
      .address(rom_address),
      .q(pm_data)
  );

  program_sequencer prog_sequencer (
      .clk(clk),
      .sync_reset(sync_reset),
      .hold_out(hold_out),
      .dont_jmp(zero_flag),
      .jmp(jump),
      .jmp_nz(conditional_jump),
      .jmp_addr(LS_nibble_ir),
      .rom_address(rom_address),
      .cache_wroffset(cache_wroffset),
      .cache_rdoffset(cache_rdoffset),
      .cache_wren(cache_wren),
      .cache_wrline(cache_wrline),
      .cache_rdline(cache_rdline),
      .cache_rdentry(cache_rdentry),
      .cache_wrentry(cache_wrentry),
      .pc(pc),
      .from_PS(from_PS),
      .NOPC8(NOPC8),
      .NOPCF(NOPCF),
      .NOPD8(NOPD8),
      .NOPDF(NOPDF),
      .from_ID(from_ID),
      .from_CU(from_CU)
  );

  instruction_decoder instr_decoder (
      .clk(clk),
      .sync_reset(sync_reset),
      .next_instr(next_instr_logic),
      .jmp(jump),
      .jmp_nz(conditional_jump),
      .ir_nibble(LS_nibble_ir),
      .i_sel(i_mux_select),
      .y_sel(y_reg_select),
      .x_sel(x_reg_select),
      .source_sel(source_select),
      .reg_en(reg_enables),
      .ir(ir),
      .from_ID(from_ID),
      .NOPC8(NOPC8),
      .NOPCF(NOPCF),
      .NOPD8(NOPD8),
      .NOPDF(NOPDF),
      .from_PS(from_PS),
      .from_CU(from_CU),
  );



  computational_unit comp_unit (
      .clk(clk),
      .sync_reset(sync_reset),
      .r_eq_0(zero_flag),
      .i_pins(i_pins),
      .nibble_ir(LS_nibble_ir),
      .i_sel(i_mux_select),
      .y_sel(y_reg_select),
      .x_sel(x_reg_select),
      .source_sel(source_select),
      .reg_en(reg_enables),
      .i(i),
      .data_bus(data_bus),
      .dm(dm),
      .o_reg(o_reg),
      .x0(x0),
      .x1(x1),
      .y0(y0),
      .y1(y1),
      .m(m),
      .r(r),
      .from_CU(from_CU),
      .NOPC8(NOPC8),
      .NOPCF(NOPCF),
      .NOPD8(NOPD8),
      .NOPDF(NOPDF),
      .from_PS(from_PS),
      .from_ID(from_ID),
  );

  data_memory datamem_1 (
      .clock(~clk),
      .address(i),
      .data(data_bus),
      .q(dm),
      .wren(reg_enables[7])
  );

  // data_memory datamem_2 (
  //     .clock(~clk),
  //     .address(i), // i = data_mem_addr
  //     .data(data_bus),
  //     .q(dm_2),
  //     .wren(write_to_dm_2)
  // );


endmodule
