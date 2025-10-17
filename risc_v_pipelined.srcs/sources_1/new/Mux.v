`timescale 1ns / 1ps


module Mux(a,b,s,c);

input [31:0]a,b;//assign to PCTarget_E to b and PCPlus4_D to a
input s;//connect to PCSrc_E 
output [31:0]c;//assign to PCF 

assign c =(~s)?a:b;
endmodule
