`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:36:00 11/05/2024 
// Design Name: 
// Module Name:    CMP 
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
module CMP(
    input [31:0] rs,
    input [31:0] rt,
    input [2:0] CMPOp,
	 output reg b_jump
    );
	 
	 always @ * begin
		case(CMPOp)
			`CMPbeq: begin
				b_jump = (rs == rt) ? 1 : 0;
			end
			`CMPsign1: begin
				b_jump = ($signed(rs) < $signed(0)) ? 1 : 0;
			end
			default: begin
				b_jump = 0;
			end
		endcase
	 end

endmodule
