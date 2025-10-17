`timescale 1ns / 1ps


module Memory_cycle(clk,rst,RegWriteM, ResultSrcM,
 MemWriteM,ALUResultM,RD_M, WriteDataM, PCPlus4_M,
 RegWriteW, ResultSrcW,ALUResultW,ReadDataW,RD_W,PCPlus4_W  );
 
input clk,rst;
input RegWriteM, ResultSrcM, MemWriteM;
input [31:0]ALUResultM;
input [4:0]RD_M;
input [31:0]WriteDataM;
input [31:0] PCPlus4_M;

output RegWriteW, ResultSrcW;
output [4:0] RD_W;
output [31:0] PCPlus4_W;
output [31:0]ReadDataW;
output [31:0]ALUResultW;


wire [31:0]ReadDataM;

reg RegWriteM_r, ResultSrcM_r;
reg [4:0]RD_M_r;
reg [31:0]ALUResultM_r,ReadDataM_r,PCPlus4_M_r;

Data_Memory dmem(.clk(clk),.rst(rst),.WE(MemWriteM),
.WD(WriteDataM),.A(ALUResultM),.RD(ReadDataM));

always@ (posedge clk or negedge rst)
begin
if (rst == 1'b0) begin
    RegWriteM_r <= 1'b0;
    ResultSrcM_r <= 1'b0;
    RD_M_r <= 5'b00000;
    ALUResultM_r <= 32'h00000000;
    ReadDataM_r <= 32'h00000000;
    PCPlus4_M_r <= 32'h00000000;
    end
else begin
    
    RegWriteM_r <= RegWriteM;
    ResultSrcM_r <= ResultSrcM;
    RD_M_r <= RD_M;
    ALUResultM_r <= ALUResultM;
    ReadDataM_r <= ReadDataM;
    PCPlus4_M_r <= PCPlus4_M;
    
    end
    end
    
    assign RegWriteW = RegWriteM_r;
    assign ResultSrcW = ResultSrcM_r;
    assign RD_W = RD_M_r;
    assign PCPlus4_W = PCPlus4_M_r;
    assign ReadDataW = ReadDataM_r;
    assign ALUResultW = ALUResultM_r;
    
    
    

 
endmodule
