module microprocessor_srom_pipe2 (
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
// wire write_to_dm_1, write_to_dm_2; // added for Q7
// wire [3:0] dm_2;
// wire jmp_to_monitor; // added for Q5
wire ld_loop_count; // added for Q9
wire [7:0] pm_data_out;
wire [7:0] pm_address_out;
reg [7:0] data_pipe;
reg [7:0] address_pipe;
reg [7:0] next_instr_logic;
reg flush_pipeline;
reg flush_pipeline_d1;


/*************************************************
MAKE SYNC_RESET
*************************************************/


always @ (posedge clk)
    sync_reset = reset;

always @ (posedge clk)
    data_pipe <= pm_data;

always @ (posedge clk)
    address_pipe <= pm_address;

always @ (posedge clk)
    if (sync_reset)
        flush_pipeline_d1 <= 1'b0;
    else
        flush_pipeline_d1 <= flush_pipeline;

always @ (*)
    if (flush_pipeline || flush_pipeline_d1)
        next_instr_logic = 8'hC8;
    else
        next_instr_logic = pm_data_out;

always @ (*)
    // if instruction is uncoditional jump or successful conditional jump, set flush_pipeline to 1
    if (jump || (conditional_jump && ~zero_flag))
        flush_pipeline = 1'b1;
    else
        flush_pipeline = 1'b0;

/*************************************************
INSTATIATIONS
*************************************************/
program_memory prog_mem (
    .clock(~clk),
    .address(pm_address_out),
    .q(pm_data)
);

comb_logic #(
    .WIDTH(8),
    .STAGES(40)
) comb_logic_inst_0 (
    .in(data_pipe),
    .out(pm_data_out)
);

comb_logic #(
    .WIDTH(8),
    .STAGES(40)
) comb_logic_inst_1 (
    .in(address_pipe),
    .out(pm_address_out)
);

program_sequencer prog_sequencer (
// program_sequencer_Q1 prog_sequencer (
// program_sequencer_Q2 prog_sequencer (
// program_sequencer_Q3 prog_sequencer (
// program_sequencer_Q4 prog_sequencer (
// program_sequencer_Q5 prog_sequencer (
// program_sequencer_Q6 prog_sequencer (
// program_sequencer_Q7 prog_sequencer (
// program_sequencer_Q8 prog_sequencer (
// program_sequencer_Q9 prog_sequencer (
// program_sequencer_Q10 prog_sequencer (
// program_sequencer_Q11 prog_sequencer (
// program_sequencer_Q12 prog_sequencer (
    .clk(clk),
    .sync_reset(sync_reset),
    .dont_jmp(zero_flag),
    .jmp(jump),
    .jmp_nz(conditional_jump),
    .jmp_addr(LS_nibble_ir),
    .pm_addr(pm_address),
    .pc(pc),
    .from_PS(from_PS),
    // inputs if need on exam
    .NOPC8(NOPC8),
    .NOPCF(NOPCF),
    .NOPD8(NOPD8),
    .NOPDF(NOPDF),
    .from_ID(from_ID),
    .from_CU(from_CU),
    // .next_instr(pm_data), // for q6
    // .ir(ir), // pass ir for Q2
    // .jmp_to_monitor(jmp_to_monitor), // added Q5
    // .ld_loop_count(ld_loop_count), // added Q9
);

instruction_decoder instr_decoder (
// instruction_decoder_Q1 instr_decoder (
// instruction_decoder_Q2 instr_decoder (
// instruction_decoder_Q3 instr_decoder (
// instruction_decoder_Q4 instr_decoder (
// instruction_decoder_Q5 instr_decoder (
// instruction_decoder_Q6 instr_decoder (
// instruction_decoder_Q7 instr_decoder (
// instruction_decoder_Q8 instr_decoder (
// instruction_decoder_Q9 instr_decoder (
// instruction_decoder_Q10 instr_decoder (
// instruction_decoder_Q11 instr_decoder (
// instruction_decoder_Q12 instr_decoder (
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
    // inputs if need on exam
    .NOPC8(NOPC8),
    .NOPCF(NOPCF),
    .NOPD8(NOPD8),
    .NOPDF(NOPDF),
    .from_PS(from_PS),
    .from_CU(from_CU),
    //.ld_loop_count(ld_loop_count)
);



computational_unit comp_unit (
// computational_unit_Q1 comp_unit (
// computational_unit_Q2 comp_unit (
// computational_unit_Q3 comp_unit (
// computational_unit_Q4 comp_unit (
// computational_unit_Q5 comp_unit (
// computational_unit_Q6 comp_unit (
// computational_unit_Q7 comp_unit (
// computational_unit_Q8 comp_unit (
// computational_unit_Q9 comp_unit (
// computational_unit_Q10 comp_unit (
// computational_unit_Q11 comp_unit (
// computational_unit_Q12 comp_unit (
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
    // .pc(pc), // passed for q7a
    // .write_to_dm_1(write_to_dm_1), // added for Q7b
    // .write_to_dm_2(write_to_dm_2), // added for Q7b
    // .dm_2(dm_2) // added for Q7b
    // .ir(ir), // for q4 and q5
    // .jmp_to_monitor(jmp_to_monitor)
);

data_memory datamem_1 (
    .clock(~clk),
    .address(i), // i = data_mem_addr
    .data(data_bus),
    .q(dm),
    .wren(reg_enables[7])
    // .wren(write_to_dm_1) // for Q7
);

// data_memory datamem_2 (
//     .clock(~clk),
//     .address(i), // i = data_mem_addr
//     .data(data_bus),
//     .q(dm_2),
//     .wren(write_to_dm_2)
// );


endmodule
