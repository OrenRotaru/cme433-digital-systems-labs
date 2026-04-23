// top level
// Oren Rotaru
module parity_top (D, F_conv, F_dav);

input [6:0] D;
output F_conv, F_dav;

parity_conventional parity_conv (
    .D(D), .F(F_conv)
);
parity_davio parity_davio (
    .D(D), .F(F_dav)
);

endmodule
