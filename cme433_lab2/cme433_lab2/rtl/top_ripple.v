module top_ripple(
    input wire clk,
    input wire Cin,
    input wire [31:0] A,
    input wire [31:0] B,
    output reg [31:0] Sum,
    output reg Cout
);

reg [31:0] A_q;
reg [31:0] B_q;
reg Cin_q;

wire [31:0] Sum_comb;
wire Cout_comb;

ripple_carry_adder #(
    .DATA_WIDTH(32)
) ripple_carry_adder_inst (
    .A(A_q),
    .B(B_q),
    .Sum(Sum_comb),
    .Cout(Cout_comb),
    .Cin(Cin_q)
);

always @(posedge clk) begin
    A_q <= A;
    B_q <= B;
    Sum <= Sum_comb;
    Cout <= Cout_comb;
    Cin_q <= Cin;
end

endmodule
