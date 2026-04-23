module CLA_adder_32bit (
    input wire [31:0] a,
    input wire [31:0] b,
    input wire cin,
    output wire [31:0] sum,
    output wire cout,
    output wire P, G
);

    wire [7:0] p_block;
    wire [7:0] g_block;
    wire [7:1] c_inter;
    wire [7:0] c;

    // Assign carries: c[0] is cin, c[1:7] from CLA unit
    assign c[0] = cin;
    assign c[7:1] = c_inter[7:1];

    // Generate 8 x 4-bit CLA adders
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_adder
            CLA_adder_4bit adder (
                .a(a[4*i+3:4*i]),
                .b(b[4*i+3:4*i]),
                .cin(c[i]),
                .sum(sum[4*i+3:4*i]),
                .cout(),  // Not used, carry comes from CLA_unit_8
                .P(p_block[i]),
                .G(g_block[i])
            );
        end
    endgenerate

    CLA_unit_8 cla_unit (
        .p(p_block),
        .g(g_block),
        .c(c_inter),
        .cin(cin),
        .cout(cout),
        .G(G),
        .P(P)
    );

endmodule
