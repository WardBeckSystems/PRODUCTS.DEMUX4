`timescale 1ns / 1ps

module const_zero_one
(
    output [31:0] ones_out,
    output [31:0] zeros_out
);

   assign zeros_out = 32'h00000000;
   assign ones_out	= 32'hFFFFFFFF;
   
endmodule
