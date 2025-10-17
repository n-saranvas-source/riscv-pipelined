`timescale 1ns / 1ps


module ALU(A,B,ALUControl,Result,Overflow,Carry, Zero, Negative);

input [31:0] A,B;
input [2:0] ALUControl;
output [31:0]Result;
output Overflow,Carry, Zero, Negative;// flags

wire Cout;
wire [31:0] sum;

assign sum = (ALUControl[0] == 1'b0)? A+B :(A +((~B)+1));

assign {Cout, Result} = (ALUControl == 3'b000)? sum:
                        (ALUControl == 3'b001)? sum:
                        (ALUControl == 3'b010)? A & B:
                        (ALUControl == 3'b011)? A|B:
                        (ALUControl == 3'b101)? {{31{1'b0}},(sum[31])} : {32{1'b0}};
                        
 assign OverFlow = ((sum[31] ^ A[31]) & 
                      (~(ALUControl[0] ^ B[31] ^ A[31])) &
                      (~ALUControl[1]));
    assign Carry = ((~ALUControl[1]) & Cout);
    assign Zero = &(~Result);// inverts the all bits and perform bitwise and operation
    assign Negative = Result[31];
endmodule
