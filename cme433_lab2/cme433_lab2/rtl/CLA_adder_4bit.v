module CLA_adder_4bit (
    input wire [3:0] a,
    input wire [3:0] b,
    input wire cin,
    output wire [3:0] sum,
    output wire cout,
    output wire P,
    output wire G
);

    wire [3:1] c;
    wire [3:0] p;
    wire [3:0] g;

    adder adder0 (.a(a[0]), .b(b[0]), .cin(cin), .s(sum[0]), .p(p[0]), .g(g[0]));
    adder adder1 (.a(a[1]), .b(b[1]), .cin(c[1]),  .s(sum[1]), .p(p[1]), .g(g[1]));
    adder adder2 (.a(a[2]), .b(b[2]), .cin(c[2]),  .s(sum[2]), .p(p[2]), .g(g[2]));
    adder adder3 (.a(a[3]), .b(b[3]), .cin(c[3]),  .s(sum[3]), .p(p[3]), .g(g[3]));

    CLA_unit_4 cla_unit (.p(p), .g(g), .c(c), .cin(cin), .cout(cout), .G(G), .P(P));




endmodule
