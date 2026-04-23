module instruction_decoder (
input clk,
input sync_reset,
input [7:0] next_instr,
input [7:0] from_PS, from_CU,
output reg jmp, jmp_nz, i_sel, x_sel, y_sel,
output reg [3:0] ir_nibble,
output reg [3:0] source_sel,
output reg [8:0] reg_en,
output reg [7:0] from_ID,
output reg [7:0] ir,
output reg NOPC8, NOPCF, NOPD8, NOPDF
);

reg x0_en, x1_en, y0_en, y1_en, r_en, m_en, i_en, dm_en, o_reg_en; // enable signals for each register

parameter x0 = 3'd0;
parameter x1 = 3'd1;
parameter y0 = 3'd2;
parameter y1 = 3'd3;
parameter r = 3'd4;
parameter o_reg = 3'd4;
parameter m = 3'd5;
parameter i = 3'd6;
parameter dm = 3'd7;

always @ (*)
if (ir == 8'hC8)
  NOPC8 = 1'b1;
else
  NOPC8 = 1'b0;

always @ (*)
if (ir == 8'hCF)
  NOPCF = 1'b1;
else
  NOPCF = 1'b0;

always @ (*)
if (ir == 8'hD8)
  NOPD8 = 1'b1;
else
  NOPD8 = 1'b0;

always @ (*)
if (ir == 8'hDF)
  NOPDF = 1'b1;
else
  NOPDF = 1'b0;

always @ (*)
reg_en <= {o_reg_en, dm_en, i_en, m_en, r_en, y1_en, y0_en, x1_en, x0_en};

always @ (*)
from_ID = 8'H00;


// define each bit in its seperate always @ statement
always @ (posedge clk)
ir <= next_instr; // does not depend on reset



always @ (*)
ir_nibble = ir[3:0]; // does not depend on reset


// for x_sel
always @ (*)
if (sync_reset == 1'b1)
  x_sel <= 1'b0;
else
    x_sel <= ir[4];

// for y_sel
always @ (*)
if (sync_reset == 1'b1)
  y_sel <= 1'b0;
else
    y_sel <= ir[3];


// for jmp
always @ (*)
if (sync_reset == 1'b1)
  jmp <= 1'b0;
else if ( ir[7:4] == 4'HE)
  jmp <= 1'b1;
else
  jmp <= 1'b0;

// for jmp_nz
always @ (*)
if (sync_reset == 1'b1)
  jmp_nz <= 1'b0;
else if ( ir[7:4] == 4'HF)
  jmp_nz <= 1'b1;
else
  jmp_nz <= 1'b0;


// for i_sel
// the only time i_sel is zero is when the i register is in the destination
// so for either a move or load
always @ (*)
if (sync_reset == 1'b1)
  i_sel <= 1'b0;
else if ( ir[7:4] == 4'H6 || ir[7:3] == 5'H16)
  i_sel <= 1'b0;
else
  i_sel <= 1'b1;


// for source_sel
// logic for decoding source_sel ouput (bits 10-15 tied to GND)
//  source_sel  //
always @ (*)
if (sync_reset == 1'b1) 
  source_sel = 4'd10;
else if (ir[7] == 1'b0)
	//	load; data_bus = ir_nibble 
	source_sel = 4'd8;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == ir[2:0]) && (ir[2:0] == o_reg) )
	// mov; data_bus = r (moving to o_reg)
	source_sel = 4'd4;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == ir[2:0]) )
	// mov; data_bus = i_pins
	source_sel = 4'd9;
else if ( (ir[7:6] == 2'b10) )
	// mov; data_bus = src (0-7, data registers)
	source_sel = {1'b0, ir[2:0]};  // concat, to make 4-bit
else
	source_sel = {1'b0, ir[2:0]};



// for reg_en[0] which is x0 enable
// x0 is enabled 2 different ways...
// 1. when the instruction is a load and dst is x0
// 2. when the instruction is a move and dst is x0
always @ (*)
if (sync_reset == 1'b1)
  x0_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == x0)
  // load instruction with x0 as dst
  x0_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == x0) )
  // move instruction with x0 as dst
  x0_en <= 1'b1;
else
  x0_en <= 1'b0;


// for reg_en[1] which is x1 enable
// x1 is enabled 2 different ways...
// 1. when the instruction is a load and dst is x1
// 2. when the instruction is a move and dst is x1
always @ (*)
if (sync_reset == 1'b1)
  x1_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == x1)
  // load instruction with x1 as dst
  x1_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == x1) )
  // move instruction with x1 as dst
  x1_en <= 1'b1;
else
  x1_en <= 1'b0;

// for reg_en[2] which is y0 enable
// y0 is enabled 2 different ways...
// 1. when the instruction is a load and dst is y0
// 2. when the instruction is a move and dst is y0
always @ (*)
if (sync_reset == 1'b1)
  y0_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == y0)
  // load instruction with y0 as dst
  y0_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == y0) )
  // move instruction with y0 as dst
  y0_en <= 1'b1;
else
  y0_en <= 1'b0;

// for reg_en[3] which is y1 enable
// y1 is enabled 2 different ways...
// 1. when the instruction is a load and dst is y1
// 2. when the instruction is a move and dst is y1
always @ (*)
if (sync_reset == 1'b1)
  y1_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == y1)
  // load instruction with y1 as dst
  y1_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == y1) )
  // move instruction with y1 as dst
  y1_en <= 1'b1;
else
  y1_en <= 1'b0;

// for reg_en[4] which is r enable (r is ALU out)
// r is enabled for ALU instructions
always @ (*)
if (sync_reset == 1'b1)
  r_en <= 1'b1;
else if ( ir[7:5] == 3'b110 )
  // ALU instruction
  r_en <= 1'b1;
else
  r_en <= 1'b0;

// for reg_en[5] which is m enable
// m is enabled 2 different ways...
// 1. when the instruction is a load and dst is m
// 2. when the instruction is a move and dst is m

always @ (*)
if (sync_reset == 1'b1)
  m_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == m)
  // load instruction with m as dst
  m_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == m) )
  // move instruction with m as dst
  m_en <= 1'b1;
else
  m_en <= 1'b0;

// for reg_en[6] which is i enable
/*
The i register is automatically incremented (therefore i is enabled) by the value in the
the m register upon execution of any load or move instructions
where ‘‘dm’’ is in the ‘‘src’’ or ‘‘dst’’ field except the move
instructions where ‘‘dm’’ is the ‘‘src’’ and ‘‘i’’ is the ‘‘dst’’. 
*/
always @ *
if (sync_reset == 1'b1) 
	// enable all registers during reset, to clear them
	i_en = 1'b1;
else if ( (ir[7] == 1'b0) && (ir[6:4] == i) )
	// load; i is a dst
	i_en = 1'b1;
else if ( (ir[7] == 1'b0) && (ir[6:4] == dm) )
	// load; dm is a dst (increment i)
	i_en = 1'b1;
else if (ir[7:6] == 2'b10)
	if (ir[5:3] == i)
		// mov; i is a dst
		i_en = 1'b1;
	else if (ir[5:3] == dm)
		// mov; dm is a dst (increment i)
		i_en = 1'b1;
	else if (ir[2:0] == dm)
		// mov; dm is a src (increment i or mov into i)
		i_en = 1'b1;
	else
		i_en = 1'b0;
else
	// no other mov or load cases where i is modified
	i_en = 1'b0;

// for reg_en[7] which is dm enable
// dm is enabled 2 different ways...
// 1. when the instruction is a load and dst is dm
// 2. when the instruction is a move and dst is dm
always @ (*)
if (sync_reset == 1'b1)
  dm_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == dm)
  // load instruction with dm as dst
  dm_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == dm) )
  // move instruction with dm as dst
  dm_en <= 1'b1;
else
  dm_en <= 1'b0;

// for reg_en[8] which is o_reg enable
// o_reg is enabled 2 different ways...
// 1. when the instruction is a load and dst is o_reg
// 2. when the instruction is a move and dst is o_reg
always @ (*)
if (sync_reset == 1'b1)
  o_reg_en <= 1'b1;
else if ((ir[7] == 1'b0) && ir[6:4] == o_reg)
  // load instruction with o_reg as dst
  o_reg_en <= 1'b1;
else if ( (ir[7:6] == 2'b10) && (ir[5:3] == o_reg) )
  // move instruction with o_reg as dst
  o_reg_en <= 1'b1;
else
  o_reg_en <= 1'b0;


endmodule