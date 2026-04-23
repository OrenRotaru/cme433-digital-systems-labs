module comb_logic #(
    parameter integer WIDTH  = 8,
    parameter integer STAGES = 64
) (
    input  wire [WIDTH-1:0] in,
    output wire [WIDTH-1:0] out
);

    // Preserve the chain so the fitter doesn't optimize it away
    (* keep = 1, preserve = 1 *) wire [WIDTH-1:0] stage [STAGES+1];

    assign stage[0] = in;

    genvar s, b;
    generate
        for (s = 0; s < STAGES; s = s + 1) begin : g_stage
            for (b = 0; b < WIDTH; b = b + 1) begin : g_bit
                lcell u_lc (.in(stage[s][b]), .out(stage[s+1][b]));
            end
        end
    endgenerate

    assign out = stage[STAGES];

endmodule
