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
    output [31:0] res,
	 output overflow
    );

	wire [31:0] 
		Add = $signed($signed(A) + $signed(B)),
 	   Sub = $signed($signed(A) - $signed(B)),
		Or = A | B,
		Lui = {B[15:0], 16'b0},
		And = A & B,
		Slt = ($signed(A) < $signed(B)) ? 1 : 0,
		Sltu = ({1'b0, A} < {1'b0, B}) ? 1 : 0,
		Rt = B;

	assign res = (ALUOp == `ALUadd) ? Add :
					 (ALUOp == `ALUsub) ? Sub :
					 (ALUOp == `ALUor) ? Or :
					 (ALUOp == `ALUlui) ? Lui :
					 (ALUOp == `ALUand) ? And :
					 (ALUOp == `ALUslt) ? Slt :
					 (ALUOp == `ALUsltu) ? Sltu :
					 (ALUOp == `ALUrt) ? Rt :
					 0;
	wire [32:0] res_ext;
	assign res_ext = (ALUOp == `ALUadd) ? ({A[31], A} + {B[31], B}) :
						  (ALUOp == `ALUsub) ? ({A[31], A} - {B[31], B}) : 
						  33'b0;
	assign overflow = (res_ext[32] != res_ext[31]);					
endmodule
