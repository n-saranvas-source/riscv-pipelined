`timescale 1ns / 1ps
module Execute_cycle(clk,rst,RegwriteE,ALUSrcE,MemWriteE, ResultSrcE,BranchE, ALUControlE, RD1_E,RD2_E, Imm_Ext_E, RD_E,PCE,PCPlus4_E,
PCSrcE,PCTarget_E, RegWriteM, ResultSrcM, MemWriteM,
 ALUResultM,WriteDataM,RD_M, PCPlus4_M,ResultW, ForwardA_E, ForwardB_E);

input clk,rst,RegwriteE;
input ALUSrcE, MemWriteE, ResultSrcE, BranchE;
input [2:0] ALUControlE; 
input [31:0] RD1_E,RD2_E; 
 input [31:0] Imm_Ext_E;
input [4:0]RD_E;
input [31:0] PCE, PCPlus4_E;
input [31:0] ResultW;
input [1:0]ForwardA_E, ForwardB_E;

output [31:0]PCTarget_E;
output PCSrcE;
output RegWriteM, ResultSrcM, MemWriteM;
output [31:0]ALUResultM;
output [4:0]RD_M;
output [31:0]WriteDataM;
output [31:0] PCPlus4_M;



wire [31:0] Src_A, Src_B_interim, Src_B;
wire [31:0]  ResultE;
wire ZeroE;


reg RegWriteE_r,MemWriteE_r,ResultSrcE_r;
reg [4:0] RD_E_r;
reg [31:0] PCPlus4_E_r;
reg [31:0]RD2_E_r;
reg [31:0]ResultE_r;


Mux_3_by_1 srca_mux (
                        .a(RD1_E),
                        .b(ResultW),
                        .c(ALUResultM),
                        .s(ForwardA_E),
                        .d(Src_A)
                        );

    // 3 by 1 Mux for Source B
    Mux_3_by_1 srcb_mux (
                        .a(RD2_E),
                        .b(ResultW),
                        .c(ALUResultM),
                        .s(ForwardB_E),
                        .d(Src_B_interim)
                        );
    // ALU Src Mux
    Mux alu_src_mux (
            .a(Src_B_interim),
            .b(Imm_Ext_E),
            .s(ALUSrcE),
            .c(Src_B)
            );

    // ALU Unit
    ALU alu (
            .A(Src_A),
            .B(Src_B),
            .Result(ResultE),
            .ALUControl(ALUControlE),
//            .OverFlow(),
//            .Carry(),
//            .Zero(ZeroE),
//            .Negative()
            );


PC_Adder branch_adder(.a(PCE),.b(Imm_Ext_E),.c(PCTarget_E));


assign PCSrcE = (rst == 1'b0)? 1'b0: ZeroE & |BranchE;

always @ (posedge clk or negedge rst) begin

if (rst == 1'b0) begin
    RegWriteE_r <= 1'b0;
    MemWriteE_r <= 1'b0;
    ResultSrcE_r <= 1'b0;
    RD_E_r <= 5'b00000;
    PCPlus4_E_r <= 31'h00000000;
    RD2_E_r <= 31'h00000000;
    ResultE_r <= 31'h00000000;;
    end
else begin
    RegWriteE_r <= RegwriteE;
    MemWriteE_r <= MemWriteE;
    ResultSrcE_r <= ResultSrcE;
    RD_E_r <= RD_E;
    PCPlus4_E_r <= PCPlus4_E;
    RD2_E_r <= RD2_E;
    ResultE_r <= ResultE;
end
end

assign RegWriteM = RegWriteE_r;
assign MemWriteM = MemWriteE_r;
assign ResultSrcM = ResultSrcE_r;
assign RD_M = RD_E_r;
assign PCPlus4_M = PCPlus4_E_r;
assign WriteDataM = RD2_E_r;
assign ALUResultM = ResultE_r;


    
assign PCSrcE = ZeroE & BranchE;
    
    
    



endmodule
