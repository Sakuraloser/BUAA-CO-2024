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
module ALU(
    input [3:0] ALUOp,
    input [31:0] A,
    input [31:0] B,
    output reg zero,
    output [31:0] res
    );

	parameter ALUadd = 4'b0001,
				 ALUsub = 4'b0010,
				 ALUor = 4'b0011,
				 ALUlui = 4'b0100,
				 ALUsign1 = 4'b0101,
				 ALUsign2 = 4'b0110,
				 ALUsign3 = 4'b0111;

	always @ * begin
		if (ALUOp == ALUsign1) begin
			zero = (A >= 0) ? 1 : 0;
		end
		else begin
			zero = (A == B) ? 1 : 0;
		end
	end
	
	wire [31:0] 
		Add = A + B,
		Sub = A - B,
		Or = A | B,
		Lui = {B[15:0], 16'b0},
		Sign2 = B << A[4:0];

	assign res = (ALUOp == ALUadd) ? Add :
					 (ALUOp == ALUsub) ? Sub :
					 (ALUOp == ALUor) ? Or :
					 (ALUOp == ALUlui) ? Lui :
					 (ALUOp == ALUsign2) ? Sign2 :
					 0;
	
endmodule
