`timescale 1ns / 1ps
// testbench for the 8 bit adder, same tests for the IP and our own adder
// change the module name on the dut line to test the other one

module tb_adder;

reg [7:0] A, B;
wire [8:0] SUM;

Adder_ip_top dut (.A(A), .B(B), .SUM(SUM));

initial begin
    A = 0;      B = 0;      #10;   // 0 + 0
    A = 8'd5;   B = 8'd7;   #10;
    A = 8'd5;   B = 8'd4;   #10;   // 9, same as the slide
    A = 8'd100; B = 8'd28;  #10;
    A = 8'd1;   B = 8'd0;   #10;
    A = 8'd127; B = 8'd1;   #10;
    A = 8'd128; B = 8'd128; #10;   // carry out = 1
    A = 8'd255; B = 8'd0;   #10;
    A = 8'd255; B = 8'd1;   #10;   // 256, carry out
    A = 8'd170; B = 8'd85;  #10;   // 10101010 + 01010101 = 255
    A = 8'd200; B = 8'd99;  #10;
    A = 8'd255; B = 8'd255; #10;   // max = 510
    $finish;
end

initial $monitor("t=%0t A=%0d B=%0d SUM=%0d", $time, A, B, SUM);

endmodule
