`timescale 1ns / 1ps


module Fetch_cycle(clk,rst,PCSrc_E, PCTarget_E,Instr_D,PC_D,PCPlus4_D);
input clk,rst;// these signals are default for every modules/stages

input PCSrc_E;//this is from control unit and the signal come from Execute stage
input [31:0]PCTarget_E;//this comes from Execute stage

output [31:0]Instr_D;//this output signal goes to Decode stage from fetch stage, that will be instruction to decode the instruction
output [31:0]PC_D; // this ouput signal also goes to decode stage that will have the address of PC
output [31:0]PCPlus4_D;//this ouput signal also goes to decode stage

// internal wires
wire [31:0]PC_F;
wire [31:0]PCF;
wire [31:0]PCPlus4_F;
wire [31:0]InstrF;
//register which store the output (which is placed after each stage to bring up the pipeline structure to it.
reg [31:0]InstrF_reg;
reg [31:0]PCPlus4_F_reg;
reg [31:0]PCF_reg;


Mux pc_mux(.a(PCPlus4_F),.b(PCTarget_E),.s(PCSrc_E),.c(PC_F));

PC_module Program_Counter(.clk(clk),.rst(rst),.PC(PCF),.PC_Next(PC_F));

Instruction_memory IMem(.rst(rst),.A(PCF),.RD(InstrF));

PC_Adder pc_adder(.a(PCF),.b(32'h00000004),.c(PCPlus4_F));

always@(posedge clk or negedge rst ) //introduction of registers which is a part of pipelining procedure
begin
    if(rst ==1'b0) 
    begin 
    InstrF_reg<= 32'h00000000;
    PCF_reg<= 32'h00000000;
    PCPlus4_F_reg<= 32'h00000000;
    end
    else begin
    InstrF_reg<=InstrF;
    PCF_reg<=PCF;
    PCPlus4_F_reg<=PCPlus4_F;
    
    end
end
    
//assigning register value to output 
assign Instr_D = (rst ==1'b0) ? 32'h00000000 : InstrF_reg;
assign PC_D = (rst ==1'b0) ? 32'h00000000 : PCF_reg;
assign PCPlus4_D = (rst ==1'b0) ? 32'h00000000 : PCPlus4_F_reg;



 
endmodule
