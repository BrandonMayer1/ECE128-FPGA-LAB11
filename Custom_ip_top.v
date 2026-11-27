`timescale 1ns / 1ps
// Q2 - new top level for the block design Custom_ip
// block design has our adder8 IP from the ip_repo with A, B and SUM made external
// SW7-SW0 = A, SW15-SW8 = B, LED8-LED0 = SUM

module Custom_ip_top(
    input [7:0] A,
    input [7:0] B,
    output [8:0] SUM
    );

Custom_ip u1 (.A_0(A), .B_0(B), .SUM_0(SUM));

endmodule
