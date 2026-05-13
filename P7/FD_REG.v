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
	 input req,
    input [31:0] F_instr,
	 input [31:0] F_pc,
	 input [4:0] F_ExcCode,
	 input [31:0] F_vpc,
	 input F_bd,
	 output reg [31:0] D_instr,
	 output reg [31:0] D_pc,
	 output reg [4:0] D_ExcCode,
	 output reg [31:0] D_vpc,
	 output reg D_bd
    );
	 
	 always @ (posedge clk) begin
		if (reset || req || flush) begin
			D_instr <= 0;
			D_pc <= req ? 32'h00004180 : 0;
			D_ExcCode <= 0;
			D_vpc <= 0;
			D_bd <= 0;
		end
		else if (WE) begin
			D_instr <= F_instr;
			D_pc <= F_pc;
			D_ExcCode <= F_ExcCode;
			D_vpc <= F_vpc;
			D_bd <= F_bd;
		end
	 end
	 
endmodule
