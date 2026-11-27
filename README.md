The purpose of this lab was to build an 8 bit unsigned adder two ways and compare them. In Q1 we used the Adder/Subtracter IP from the Vivado IP Catalog in a block design (Adder_ip). It is set to unsigned with 8 bit inputs, a 9 bit output so the carry out is kept, and latency 0 so it is just combinational. In Q2 we made our own adder8 out of 8 full adders from Lab 2 hooked up as a ripple carry adder, packaged it as a custom IP, and used it in a second block design (Custom_ip).

Adder_ip_top is the top level for Q1 and Custom_ip_top is the top level for Q2. Both connect the block design ports to the switches and LEDs. The packaged IP is in the ip_repo folder.

On the board SW7-SW0 = A, SW15-SW8 = B, and LED8-LED0 = SUM (LED8 is the carry out).

tb_adder tests the Vivado IP and tb_adder8 tests our adder. Both run the same 12 cases, including 0 + 0, 255 + 1 and 255 + 255.

Run Instructions, Create a new project, selecting the board type you are uploading to (Basys3) For Q1, Create Block Design named Adder_ip and add the Adder/Subtracter IP (Fabric, unsigned, A and B width 8, output width 9, latency 0) Make A, B and S external, validate, save, and Generate Output Products Add Adder_ip_top under the design folder and set it as top Add tb_adder under the simulation folder For Q2, add Settings > IP > Repository and point it to ip_repo Create Block Design named Custom_ip, add adder8, and make A, B and SUM external Generate Output Products and set Custom_ip_top as top, with tb_adder8 for simulation Add Basys3_adder.xdc under the constraint folder Run Synthesis Run Implementation Run Generate Bitstream Find the device and program

Example: SW7-SW0 = 00000101 (5) and SW15-SW8 = 00000100 (4), then LED8-LED0 show 000001001 (9).
