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
		Lui = {B[15:0], 16'b0};
	wire [31:0] Sign1, Sign2;
	
	assign 
		Sign1 = 0,
		Sign2 = 0;
		
	reg [31:0] Sign3, count;
	integer i;
	always @ * begin
		Sign3 = 0;
		count = 0;
		for(i = 0; i < 32; i = i + 1) begin
			if(A[i] == 1) begin
				count = count + 1;
				if(count > Sign3) 
					Sign3 = count;
			end
			else begin
				count = 0;
			end
		end
	end
	
	assign res = (ALUOp == `ALUadd) ? Add :
					 (ALUOp == `ALUsub) ? Sub :
					 (ALUOp == `ALUor) ? Or :
					 (ALUOp == `ALUlui) ? Lui :
					 (ALUOp == `ALUsign1) ? Sign1 :
					 (ALUOp == `ALUsign2) ? Sign2 :
					 (ALUOp == `ALUsign3) ? Sign3 :
					 0;
	
endmodule
