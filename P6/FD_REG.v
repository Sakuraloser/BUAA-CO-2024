`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:34:18 11/05/2024 
// Design Name: 
// Module Name:    RegD 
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
module FD_REG(
	 input clk,
	 input reset,
	 input WE,
	 input flush,
    input [31:0] F_instr,
	 output [31:0] D_instr,
	 input [31:0] F_pc,
	 output [31:0] D_pc
    );
	 
	 reg [31:0] reg_instr;
	 reg [31:0] reg_pc;
	 
	 always @ (posedge clk) begin
		if (reset || flush) begin
			reg_instr <= 0;
			reg_pc <= 0;
		end
		else if (WE) begin
			reg_instr <= F_instr;
			reg_pc <= F_pc;
		end
	 end
	 
	 assign D_instr = reg_instr,
			  D_pc = reg_pc;
	 
endmodule
