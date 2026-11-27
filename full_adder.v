`timescale 1ns / 1ps
// 1 bit full adder from lab 2

module full_adder(
    input a,
    input b,
    input cin,
    output s,
    output cout
    );

assign s = a ^ b ^ cin;
assign cout = (a & b) | (cin & (a ^ b));

endmodule
