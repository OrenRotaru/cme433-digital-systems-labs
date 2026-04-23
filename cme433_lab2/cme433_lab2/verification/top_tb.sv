`timescale 1ns/1ns

module top_tb ();

localparam int unsigned DATA_WIDTH = 32;

// ====== Variables ======
bit clk;
logic [DATA_WIDTH-1:0] A;
logic [DATA_WIDTH-1:0] B;
logic [DATA_WIDTH-1:0] Sum_rca;
logic Cout_rca;
logic [DATA_WIDTH-1:0] Sum_cla;
logic Cout_cla;
logic P_cla;
logic G_cla;
logic Cin;



// ====== Driving the clk ======
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// ====== DUTs ======
top_ripple top_ripple_inst (
    .clk(clk),
    .Cin(Cin),
    .A(A),
    .B(B),
    .Sum(Sum_rca),
    .Cout(Cout_rca)
);

top_CLA top_CLA_inst (
    .clk(clk),
    .cin(Cin),
    .A(A),
    .B(B),
    .Sum(Sum_cla),
    .Cout(Cout_cla),
    .P(P_cla),
    .G(G_cla)
);


// ====== Testbench ======
adder_tb #(
    .DATA_WIDTH(DATA_WIDTH)
) tb (
    .clk(clk),
    .Cin(Cin),
    .A(A),
    .B(B),
    .Sum_rca(Sum_rca),
    .Cout_rca(Cout_rca),
    .Sum_cla(Sum_cla),
    .Cout_cla(Cout_cla),
    .P_cla(P_cla),
    .G_cla(G_cla)
);

endmodule





