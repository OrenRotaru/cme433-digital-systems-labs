module microprocessor (
input clk, reset,
input [3:0] i_pins,
output wire [3:0] o_reg,
output wire [7:0] pm_address, pm_data, pc,
output wire [7:0] ir, from_ID, from_PS,
output wire [8:0] reg_enables,
output wire NOPC8, NOPCF, NOPD8, NOPDF,
output wire [7:0] from_CU,
output wire [3:0] x0, x1, y0, y1, m, r, i,
output wire zero_flag,
output reg sync_reset

);

wire jump, conditional_jump, i_mux_select, y_reg_select, x_reg_select;
wire [3:0] LS_nibble_ir, source_select, data_bus, dm;

wire ld_loop_count; // added for Q9
wire run; // run signal from program sequencer
(* keep *) (* noprune *) reg [7:0] instr_decoder_input; // multiplexed input to instruction decoder


/*************************************************
MAKE SYNC_RESET
*************************************************/


always @ (posedge clk)
    sync_reset = reset;

/*************************************************
MULTIPLEXER BEFORE INSTRUCTION DECODER
*************************************************/
// Selects pm_data when run is high, otherwise inputs NOPCF (8'HCCF)
always @ (*)
if (run)
    instr_decoder_input = pm_data;
else
    instr_decoder_input = 8'hCF;

/*************************************************
INSTATIATIONS
*************************************************/
program_memory prog_mem (
    .clock(~clk),
    .address(pm_address),
    .q(pm_data)
);

program_sequencer prog_sequencer (
    .clk(clk),
    .sync_reset(sync_reset),
    .dont_jmp(zero_flag),
    .jmp(jump),
    .jmp_nz(conditional_jump),
    .jmp_addr(LS_nibble_ir),
    .pm_addr(pm_address),
    .pc(pc),
    .from_PS(from_PS),
    .run(run), // run output
    // inputs if need on exam
    .NOPC8(NOPC8),
    .NOPCF(NOPCF),
    .NOPD8(NOPD8),
    .NOPDF(NOPDF),
    .from_ID(from_ID),
    .from_CU(from_CU),
);

instruction_decoder instr_decoder (
    .clk(clk),
    .sync_reset(sync_reset),
    .next_instr(instr_decoder_input), // multiplexed input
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
    // inputs if need on exam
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
    // inputs if need on exam
    .NOPC8(NOPC8),
    .NOPCF(NOPCF),
    .NOPD8(NOPD8),
    .NOPDF(NOPDF),
    .from_PS(from_PS),
    .from_ID(from_ID),
);

data_memory datamem_1 (
    .clock(~clk),
    .address(i), // i = data_mem_addr
    .data(data_bus),
    .q(dm),
    .wren(reg_enables[7])
);


endmodule
