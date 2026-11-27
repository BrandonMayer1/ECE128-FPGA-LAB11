`timescale 1ns / 1ps
// 8 bit ripple carry adder made out of 8 full adders
// the last carry out is sum[8]

module adder8(
    input [7:0] A,
    input [7:0] B,
    output [8:0] SUM
    );

wire [8:0] c;   // carry chain
assign c[0] = 1'b0;

full_adder fa0 (A[0], B[0], c[0], SUM[0], c[1]);
full_adder fa1 (A[1], B[1], c[1], SUM[1], c[2]);
full_adder fa2 (A[2], B[2], c[2], SUM[2], c[3]);
full_adder fa3 (A[3], B[3], c[3], SUM[3], c[4]);
full_adder fa4 (A[4], B[4], c[4], SUM[4], c[5]);
full_adder fa5 (A[5], B[5], c[5], SUM[5], c[6]);
full_adder fa6 (A[6], B[6], c[6], SUM[6], c[7]);
full_adder fa7 (A[7], B[7], c[7], SUM[7], c[8]);

assign SUM[8] = c[8];

endmodule
