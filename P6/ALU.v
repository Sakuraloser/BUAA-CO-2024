`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:12:23 10/29/2024 
// Design Name: 
// Module Name:    ALU 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
`include "constant.v"
module ALU(
    input [3:0] ALUOp,
    input [31:0] A,
    input [31:0] B,
    output [31:0] res
    );

	wire [31:0] 
		Add = $signed($signed(A) + $signed(B)),
 	   Sub = $signed($signed(A) - $signed(B)),
		Or = A | B,
		Lui = {B[15:0], 16'b0},
		And = A & B,
		Slt = ($signed(A) < $signed(B)) ? 1 : 0,
		Sltu = ({1'b0, A} < {1'b0, B}) ? 1 : 0;
		
	wire [31:0] 
		Sign1 = 0,
		Sign2 = 0,
		Sign3 = $signed($signed(A) + $signed(B));

	assign res = (ALUOp == `ALUadd) ? Add :
					 (ALUOp == `ALUsub) ? Sub :
					 (ALUOp == `ALUor) ? Or :
					 (ALUOp == `ALUlui) ? Lui :
					 (ALUOp == `ALUand) ? And :
					 (ALUOp == `ALUslt) ? Slt :
					 (ALUOp == `ALUsltu) ? Sltu :
					 (ALUOp == `ALUsign1) ? Sign1 :
					 (ALUOp == `ALUsign2) ? Sign2 :
					 (ALUOp == `ALUsign3) ? Sign3 :
					 0;
	
endmodule
