`timescale 1ns / 1ps
// Q1 - top level for the block design Adder_ip
// block design has the Adder/Subtracter IP (8 bit unsigned add, 9 bit out, latency 0)
// with A, B and S made external (A_0, B_0, S_0)
// SW7-SW0 = A, SW15-SW8 = B, LED8-LED0 = SUM

module Adder_ip_top(
    input [7:0] A,
    input [7:0] B,
    output [8:0] SUM
    );

Adder_ip u1 (.A_0(A), .B_0(B), .S_0(SUM));

endmodule
