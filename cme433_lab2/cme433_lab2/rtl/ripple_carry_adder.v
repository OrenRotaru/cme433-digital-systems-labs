module ripple_carry_adder #(
    parameter DATA_WIDTH = 32
) (
    input wire [DATA_WIDTH-1:0] A,
    input wire [DATA_WIDTH-1:0] B,
    input wire Cin,
    output wire [DATA_WIDTH-1:0] Sum,
    output wire Cout
);


wire [DATA_WIDTH:0] C;

assign C[0] = Cin;
assign Cout = C[DATA_WIDTH];

genvar i;
generate
    for (i = 0; i < DATA_WIDTH; i = i + 1) begin : gen_fa
        full_adder fa (
            .A(A[i]),
            .B(B[i]),
            .Cin(C[i]),
            .S(Sum[i]),
            .Cout(C[i+1])
        );
    end
endgenerate




endmodule
