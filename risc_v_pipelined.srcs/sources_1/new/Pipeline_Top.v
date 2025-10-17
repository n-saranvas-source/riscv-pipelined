`timescale 1ns / 1ps


module Pipeline_Top(clk,rst,);

input clk,rst;


wire PCSrc_E;
wire [31:0]PCTarget_E;
wire [31:0]Instr_D;
wire [31:0]PC_D,PCPlus4_D, PCE, PCPlus4_E;
wire [31:0]ResultW,WriteDataM,ALUResultM, PCPlus4_M;
wire RegWriteW,RegWriteM,ResultSrcM,MemWriteM,ResultSrcW;
wire [4:0]RDW,RD_E,RD_M;
wire RegWriteE,ALUSrcE, MemWriteE, ResultSrcE, BranchE;
wire [2:0] ALUControlE,ALUResultW,ReadDataW;
wire [31:0]RD1_E,RD2_E;
wire [31:0] Imm_Ext_E,PCPlus4_W;
wire [4:0] RS1_E, RS2_E;
wire [1:0] ForwardBE, ForwardAE;


Fetch_cycle Fetch(.clk(clk),.rst(rst),
.PCSrc_E(PCSrc_E), 
.PCTarget_E(PCTarget_E),
.Instr_D(Instr_D),
.PC_D(PC_D),
.PCPlus4_D(PCPlus4_D));

Decode_Cycle Decode(.clk(clk),.rst(rst),
.InstrD(Instr_D), 
.PCD(PC_D), 
.PCPlus4_D(PCPlus4_D), 
.RegWriteW(RegWriteW),
.RDW(RDW),
.ResultW(ResultW),
.RegWriteE(RegWriteE),
.ALUSrcE(ALUSrcE), 
.MemWriteE(MemWriteE), 
.ResultSrcE(ResultSrcE), 
.BranchE(BranchE), 
.ALUControlE(ALUControlE), 
.RD1_E(RD1_E),
.RD2_E(RD2_E),
.Imm_Ext_E(Imm_Ext_E),
.RD_E(RD_E),
.PCE(PCE),
.PCPlus4_E(PCPlus4_E),
.RS1_E(RS1_E),
.RS2_E(RS2_E));

Execute_cycle Execute(.clk(clk),.rst(rst),
.RegwriteE(RegWriteE),
.ALUSrcE(ALUSrcE),
.MemWriteE(MemWriteE), 
.ResultSrcE(ResultSrcE),
.BranchE(BranchE), 
.ALUControlE(ALUControlE), 
.RD1_E(RD1_E),
.RD2_E(RD2_E), 
.Imm_Ext_E(Imm_Ext_E), 
.RD_E(RD_E),
.PCE(PCE),
.PCPlus4_E(PCPlus4_E),
.PCSrcE(PCSrc_E),
.PCTarget_E(PCTarget_E), 
.RegWriteM(RegWriteM), 
.ResultSrcM(ResultSrcM), 
.MemWriteM(MemWriteM), 
.ALUResultM(ALUResultM),
.WriteDataM(WriteDataM),
.RD_M(RD_M), 
.PCPlus4_M(PCPlus4_M),
.ResultW(ResultW),
.ForwardA_E(ForwardAE),
.ForwardB_E(ForwardBE));

Memory_cycle mem(.clk(clk),.rst(rst),
.RegWriteM(RegWriteM), 
.ResultSrcM(ResultSrcM),
 .MemWriteM(MemWriteM),
 .ALUResultM(ALUResultM),
 .RD_M(RD_M), 
 .WriteDataM(WriteDataM), 
 .PCPlus4_M(PCPlus4_M),
 .RegWriteW(RegWriteW), 
 .ResultSrcW(ResultSrcW),
 .ALUResultW(ALUResultW),
 .ReadDataW(ReadDataW),
 .RD_W(RDW),
 .PCPlus4_W(PCPlus4_W)  );
 
 
 Write_back Write(.clk(clk),.rst(rst),
 .ResultSrcW(ResultSrcW), 
 .PCPlus4_W(PCPlus4_W), 
 .ReadDataW(ReadDataW), 
 .ALUResultW(ALUResultW),
 .ResultW(ResultW));

endmodule
