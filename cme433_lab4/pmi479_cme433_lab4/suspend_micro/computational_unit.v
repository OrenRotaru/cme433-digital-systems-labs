module computational_unit (
input wire NOPC8, NOPCF, NOPD8, NOPDF, // just in case inputs
input wire [7:0] from_ID, from_PS,
input wire clk, sync_reset, i_sel, y_sel, x_sel,
input wire [3:0] nibble_ir, source_sel, i_pins, dm,
input wire [8:0] reg_en,
output reg r_eq_0,
output reg [3:0] i, data_bus, o_reg,
output reg [3:0] x0, x1, y0, y1, m, r, // REGISTERS
output reg [7:0] from_CU
);
// REGISTERS
reg [3:0] alu_out;

always @ (*)
from_CU = 8'H00;


// ALU WIRE DEFINITIONS
reg alu_out_eq_0;
reg [3:0] x, y;
reg [2:0] alu_func;
reg ir_3;
reg reset_output;

//// 4-bit pm_data
reg [3:0] pm_data;

always @ *
pm_data = nibble_ir;


// x0 register
always @ (posedge clk)
if (reg_en[0] == 1'b1)
    x0 <= data_bus;
else
    x0 <= x0;

// x1 register
always @ (posedge clk)
if (reg_en[1] == 1'b1)
    x1 <= data_bus;
else
    x1 <= x1;

// y0 register
always @ (posedge clk)
if (reg_en[2] == 1'b1)
    y0 <= data_bus;
else
    y0 <= y0;

// y1 register
always @ (posedge clk)
if (reg_en[3] == 1'b1)
    y1 <= data_bus;
else
    y1 <= y1;

// r_eq_0 register
always @ (posedge clk)
if (sync_reset == 1'b1)
    r_eq_0 <= 1'b1;
else if (reg_en[4] == 1'b1)
    r_eq_0 <= alu_out_eq_0;
else
    r_eq_0 <= r_eq_0;

// r register
always @ (posedge clk)
if (sync_reset == 1'b1)
    r <= 4'h0;
else if (reg_en[4] == 1'b1)
    r <= alu_out;
else
    r <= r;

// m register
always @ (posedge clk)
if (reg_en[5] == 1'b1)
    m <= data_bus;
else
    m <= m;

// i register
always @ (posedge clk)
if ((reg_en[6] == 1'b1) && (i_sel == 1'b0))
    i <= data_bus;
else if ((reg_en[6] == 1'b1) && (i_sel == 1'b1))
    i <= i + m;
else
    i <= i;

// o_reg register
always @ (posedge clk)
if (reg_en[8] == 1'b1)
    o_reg <= data_bus;
else
    o_reg <= o_reg;


// data_bus
always @ (*)
// use a case statement to select the data_bus using source select
case (source_sel)
    4'd0: data_bus = x0;
    4'd1: data_bus = x1;
    4'd2: data_bus = y0;
    4'd3: data_bus = y1;
    4'd4: data_bus = r;
    4'd5: data_bus = m;
    4'd6: data_bus = i;
    4'd7: data_bus = dm;
    4'd8: data_bus = pm_data; // pm_data
    4'd9: data_bus = i_pins;
    default: data_bus = 4'h0;
endcase

/********************************** ALU **********************************/
/***************INPUTS**********************/



// ir_3
always @ (*)
ir_3 = nibble_ir[3];

// alu_func
always @ (*)
alu_func = nibble_ir[2:0];

// x
always @ (*)
if (x_sel == 1'b0)
    x = x0;
else
    x = x1;

// y
always @ (*)
if (y_sel == 1'b0)
    y = y0;
else
    y = y1;

reg [7:0] x_mul_y;

always @ (*)
x_mul_y = x*y;

/***************OUTPUTS**********************/

// alu_out
always @ (*)
if (sync_reset == 1'b1)
    alu_out = 4'b0; // reset, clear the alu result
else
    casex ({alu_func, ir_3})
        4'b000_0: alu_out = -x; // two's complement on x
        4'b000_1: alu_out = r; // no operation
        4'b001_x: alu_out = x - y; // subtraction using unsigned arguments
        4'b010_x: alu_out = x + y ; // addition using unsigned arguments
        // Most significant nibble of x*y (most significant 4 bits of 8 bit product) multiplication of unsigned arguments
        4'b011_x: alu_out = x_mul_y[7:4];
        // Least significant nibble of x*y (most significant 4 bits of 8 bit product) multiplication of unsigned arguments
        4'b100_x: alu_out = x_mul_y[3:0];
        4'b101_x: alu_out = x^y; // bitwise XOR
        4'b110_x: alu_out = x&y; // bitwise AND
        4'b111_0: alu_out = ~x; // Ones complement on x
        4'b111_1: alu_out = r; // no operation
        default: alu_out = r; // no operation
    endcase

// alu_out_eq_0
always @ (*)
if (alu_out == 4'b0)
    alu_out_eq_0 = 1'b1;
else
    alu_out_eq_0 = 1'b0;




endmodule