// Provides the address for the program memory
// Program memory is the ROM where instructions for the microprocessor are stored
// The address fed to the ROM determines the sequence of the instructions that are executed

module program_sequencer(
input wire clk,
input wire sync_reset,
input wire NOPC8, NOPCF, NOPD8, NOPDF,
input wire jmp,
input wire jmp_nz,
input wire special_jump,
input wire [3:0] jmp_addr,
input wire dont_jmp,
output reg [7:0] from_PS,
output reg [7:0] pc,
output wire hold_out, // Changed to 'wire' since it is a combinational output
output reg [4:0] cache_wroffset, cache_rdoffset,
output reg cache_wren,
output reg [7:0] rom_address
);

// Internal Register and Wire Declarations
reg [4:0] hold_count; // 5-bit counter (0 to 31) (Instruction 4)
reg start_hold, end_hold, hold;
reg sync_reset_1_reg, sync_reset_1, reset_1shot;
reg [7:0] pm_addr_prev, pm_addr;

assign from_PS = 8'H0;

assign start_hold = (pc[7:5] != pm_addr[7:5] || reset_1shot == 1'b1);

assign end_hold = (hold_count == 5'd31) && hold;

assign hold_out = (start_hold | hold) & ~end_hold;


always @ (posedge clk) begin
	if (start_hold)
		hold <= 1'b1;
	else if (end_hold)
		hold <= 1'b0;
	else
		hold <= hold;
end

always @ (posedge clk) begin
	if (reset_1shot)
		hold_count <= 5'd0;
	else if (hold)
		hold_count <= hold_count + 1'b1;
	else
		hold_count <= hold_count;
end

always @ (*)
	if (hold)
		pm_addr = pc;
	else
		pm_addr = pm_addr_prev;

always @ (*)
    if (sync_reset == 1'b1)
        pm_addr_prev = 8'h00;
    else if (jmp == 1'b1 | (jmp_nz == 1'b1 && dont_jmp == 1'b0))
        pm_addr_prev = {jmp_addr, 4'h0}; // Unconditional jump
    else
        pm_addr_prev = pc + 8'h01; // Default: Increment the PC

always @ (posedge clk)
	pc <= pm_addr;

// Cache Logic

always @ (*) begin
    if (reset_1shot == 1'b1)
        rom_address = 8'd0; // rom_address is the 8-bit output of a combinational logic that outputs 0 when "reset_1shot" is high
    else if (start_hold == 1'b1)
        rom_address = {pm_addr[7:5], 5'd0}; // is set to {pm_address[7:5], 5'd0} when "start_hold" is high
    else if (sync_reset == 1'b1)
        rom_address = {3'd0, hold_count + 5'd1}; // is set to {3'd0, hold_count + 5'd1} when "sync_reset" is high
    else
        rom_address = {pc[7:5], hold_count + 5'd1}; // otherwise it is set to {pc[7:5], hold_count + 5'd1}
end


assign cache_wroffset = hold_count;
assign cache_rdoffset = pm_addr[4:0];
assign cache_wren = hold;

always @ (*)
	if (sync_reset_1 == 1'b0 && sync_reset == 1'b1)
		reset_1shot = 1'b1;
	else
		reset_1shot = 1'b0;

assign sync_reset_1 = sync_reset_1_reg;

always @(posedge clk) begin
	if (sync_reset) begin
		sync_reset_1_reg <= 1'b0;
	end else begin
		sync_reset_1_reg <= sync_reset;
	end
end

endmodule
