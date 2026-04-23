module CLA_unit_8 (
    input wire [7:0] p, g,
    output wire [7:1] c,
    input wire cin,
    output wire cout,
    output wire G,P
);


wire [7:0] g_temp, p_temp;

assign g_temp[0] = g[0];
assign p_temp[0] = p[0];

genvar i;
    generate
        for (i = 1; i <= 7; i = i + 1) begin : gen_temps
            assign g_temp[i] = g[i] | (p[i] & g_temp[i-1]);
            assign p_temp[i] = p[i] & p_temp[i-1];
        end
    endgenerate


generate
    for (i = 1; i <= 7; i = i + 1) begin : gen_carries
        assign c[i] = g_temp[i-1] | (p_temp[i-1] & cin);
    end
endgenerate

assign cout = g_temp[7] | (p_temp[7] & cin);

assign P = p_temp[7];
assign G = g_temp[7];


endmodule
