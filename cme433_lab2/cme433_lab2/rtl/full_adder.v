module full_adder (
    input A, B, Cin,
    output S, Cout
);

wire w1, w2, w3;

assign w1 = A ^ B;
assign S = w1 ^ Cin;
assign w2 = w1 & Cin;
assign w3 = A & B;
assign Cout = w2 | w3;

endmodule
