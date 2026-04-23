module CLA_adder_16bit (
    input wire [15:0] a,
    input wire [15:0] b,
    input wire cin,
    output wire [15:0] sum,
    output wire cout,
    output wire P,
    output wire G
);

  wire [3:1] c;
  wire [3:0] p;
  wire [3:0] g;

  CLA_adder_4bit adder0 (
      .a(a[3:0]),
      .b(b[3:0]),
      .cin(cin),
      .sum(sum[3:0]),
      .cout(c[1]),
      .P(p[0]),
      .G(g[0])
  );
  CLA_adder_4bit adder1 (
      .a(a[7:4]),
      .b(b[7:4]),
      .cin(c[1]),
      .sum(sum[7:4]),
      .cout(c[2]),
      .P(p[1]),
      .G(g[1])
  );
  CLA_adder_4bit adder2 (
      .a(a[11:8]),
      .b(b[11:8]),
      .cin(c[2]),
      .sum(sum[11:8]),
      .cout(c[3]),
      .P(p[2]),
      .G(g[2])
  );
  CLA_adder_4bit adder3 (
      .a(a[15:12]),
      .b(b[15:12]),
      .cin(c[3]),
      .sum(sum[15:12]),
      .cout(),
      .P(p[3]),
      .G(g[3])
  );

  CLA_unit_4 cla_unit (.p(p), .g(g), .c(c), .cin(cin), .cout(cout), .G(G), .P(P));

endmodule
