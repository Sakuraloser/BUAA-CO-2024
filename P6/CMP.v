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
			`CMPbeq: 
				b_jump = (rs == rt);
			`CMPbne:
				b_jump = !(rs == rt);
			`CMPsign2:
				b_jump = (rt == 0);
			default:
				b_jump = 0;
		endcase
	 end

endmodule
