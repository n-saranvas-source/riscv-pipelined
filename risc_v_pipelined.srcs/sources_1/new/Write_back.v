`timescale 1ns / 1ps


module Write_back(clk,rst,ResultSrcW, PCPlus4_W, ReadDataW, ALUResultW,ResultW);

input clk,rst,ResultSrcW;
input [31:0] PCPlus4_W;
input [31:0]ReadDataW, ALUResultW;
output [31:0] ResultW;

//Mux wb_mux(.a(ALUResultW),.b(ReadDataW),.s(ResultSrcW),.c(ResultW));

Mux_3_by_1 wb_mux (.a(ALUResultW),.b(ReadDataW),.c(PCPlus4_W),.s(ResultSrcW),.d(ResultW));
endmodule
