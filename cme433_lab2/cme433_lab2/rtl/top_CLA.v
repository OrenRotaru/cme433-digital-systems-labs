module top_CLA(
    input wire clk,
    input wire cin,
    input wire [31:0] A,
    input wire [31:0] B,
    output reg [31:0] Sum,
    output reg Cout,
    output reg P,
    output reg G
);

reg [31:0] A_q;
reg [31:0] B_q;
reg cin_q;

wire [31:0] Sum_comb;
wire Cout_comb;
wire P_comb;
wire G_comb;

always @(posedge clk) begin
    A_q <= A;
    B_q <= B;
    cin_q <= cin;
end

CLA_adder_32bit CLA_adder_32bit_inst (
    .a(A_q),
    .b(B_q),
    .cin(cin_q),
    .sum(Sum_comb),
    .cout(Cout_comb),
    .P(P_comb),
    .G(G_comb)
);

always @(posedge clk) begin
    Sum <= Sum_comb;
    Cout <= Cout_comb;
    P <= P_comb;
    G <= G_comb;
end

endmodule
