//`timescale 1ns / 1ps

//module Fetch_cycle_tb();
//reg clk=0;
//reg rst;
//reg PCSrc_E;
//reg [31:0] PCTarget_E;
//wire [31:0]Instr_D,PC_D,PCPlus4_D;



//Fetch_cycle dut(.clk(clk),.rst(rst),.PCSrc_E(PCSrc_E),.PCTarget_E(PCTarget_E),
//.Instr_D(Instr_D),.PC_D(PC_D),.PCPlus4_D(PCPlus4_D));

//always begin

//clk =~clk;
//#50;
//end
//initial begin
//rst<=1'b0;
//#200;
//rst <= 1'b1;
//PCSrc_E <= 1'b0;
//PCTarget_E <= 32'h00000000;
//#500;
//$finish;


//end


//endmodule
