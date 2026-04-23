module microprocessor(
input wire clk,
input wire reset,
input wire [3:0] i_pins,
output reg [3:0] o_reg, dm,
output reg [7:0] pm_data, pc, cache_out, rom_address, ir,
output reg [8:0] reg_enables, 
output reg [7:0] from_ID, from_CU, from_PS,
output reg NOPCF, NOPC8, NOPD8, NOPDF,
output reg [3:0] x0, x1, y0, y1, r, m, i,
output reg zero_flag,
output reg sync_reset,
output reg [4:0] cache_rdoffset, cache_wroffset,
output reg cache_wren,
output reg jump, conditional_jump
);

wire i_mux_select, y_reg_select, x_reg_select;
wire [3:0] LS_nibble_ir, source_select, data_bus; // i = data_mem_addr
wire hold_out;
wire [7:0] next_instr_modi;

always @ *
	if (hold_out)
		next_instr_modi <= 8'HC8;
	else
		next_instr_modi <= cache_out;

always @ (posedge clk) begin
	sync_reset = reset;
end

cache cache_inst(
	.clk(clk),
	.data(pm_data),
	.rdoffset(cache_rdoffset),
	.wroffset(cache_wroffset),
	.wren(cache_wren),
	.q(cache_out)
);

program_memory prog_mem(
	.clock(~clk), 
	.address(rom_address), 
	.q(pm_data)
	);

instruction_decoder instr_decoder(
	.clk(clk),
	.sync_reset(sync_reset),
	.next_instr(next_instr_modi),
	.jmp(jump),
	.jmp_nz(conditional_jump),
	.ir_nibble(LS_nibble_ir),
	.i_sel(i_mux_select),
	.y_sel(y_reg_select),
	.x_sel(x_reg_select),
	.source_sel(source_select),
	.reg_en(reg_enables),
	.ir(ir),
	.NOPC8(NOPC8),
	.NOPCF(NOPCF),
	.NOPD8(NOPD8),
	.NOPDF(NOPDF),
	.from_ID(from_ID)
	);

program_sequencer prog_sequencer(
	.clk(clk),
	.sync_reset(sync_reset),
	.jmp(jump),
	.jmp_nz(conditional_jump),
	.jmp_addr(LS_nibble_ir),
	.dont_jmp(zero_flag),
	.pc(pc),
	.from_PS(from_PS),
	.hold_out(hold_out),
	.rom_address(rom_address),
	.cache_wroffset(cache_wroffset),
	.cache_rdoffset(cache_rdoffset),
	.cache_wren(cache_wren),
	.NOPC8(NOPC8),
	.NOPCF(NOPCF),
	.NOPD8(NOPD8),
	.NOPDF(NOPDF)
	);

computational_unit comp_unit(
	.clk(clk),
	.sync_reset(sync_reset),
	.ir_nibble(LS_nibble_ir),
	.i_sel(i_mux_select),
	.y_sel(y_reg_select),
	.x_sel(x_reg_select),
	.source_sel(source_select),
	.reg_en(reg_enables),
	.r_eq_0(zero_flag),
	.i_pins(i_pins),
	.i(i),
	.data_bus(data_bus),
	.dm(dm),
	.o_reg(o_reg),
	.x0(x0),
	.x1(x1),
	.y0(y0),
	.y1(y1),
	.r(r),
	.m(m),
	.NOPC8(NOPC8),
	.NOPCF(NOPCF),
	.NOPD8(NOPD8),
	.NOPDF(NOPDF),
	.from_CU(from_CU)
	);

data_memory data_mem(
	.clock(~clk),
	.address(i),
	.data(data_bus),
	.q(dm),
	.wren(reg_enables[7])
	);



endmodule