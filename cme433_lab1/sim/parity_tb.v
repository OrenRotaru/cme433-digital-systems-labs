`timescale 1ps/1ps

module parity_tb ();

reg [6:0] D;
wire F_conv;
wire F_dav;
integer i; // integer is 32 bits in verilog, should be more than enough for 7 bit representation (up to 127)

parity_top dut_top (
    .D(D), .F_conv(F_conv), .F_dav(F_dav)
);

initial begin
$dumpfile( "dump.fst" );
$dumpvars;
$display( "Beginning simulation." );
for (i = 0; i < 128; i = i + 1) begin
    D = i[6:0];
    #1;
    if (F_conv !== F_dav) begin
        $display("Error at D=%0b (%0d): conventional=%0b davio=%0b", D, D, F_conv, F_dav);
        $fatal;
    end
end
$display("All 128 combinations matched.");
$stop;
end

endmodule
