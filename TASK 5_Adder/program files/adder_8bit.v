module adder_8bit(
    input [7:0] A,
    input [7:0] B,
    input Cin,
    output [7:0] Sum,
    output Cout
);

wire c4;

ripple_adder R1 (
    .A(A[3:0]),
    .B(B[3:0]),
    .Cin(Cin),
    .Sum(Sum[3:0]),
    .Cout(c4)
);

ripple_adder R2 (
    .A(A[7:4]),
    .B(B[7:4]),
    .Cin(c4),
    .Sum(Sum[7:4]),
    .Cout(Cout)
);

endmodule