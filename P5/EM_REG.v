`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:56:31 11/06/2024 
// Design Name: 
// Module Name:    EM_REG 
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
module EM_REG(
    input clk,
    input reset,
	 input [31:0] E_instr,
	 input [31:0] E_pc,
	 input [31:0] E_AO,
	 input [31:0] E_rt_data,
	 input [31:0] E_imm32,
	 input E_regwrite,
	 output [31:0] M_instr,
	 output [31:0] M_pc,
	 output [31:0] M_AO,
	 output [31:0] M_rt_data,
	 output [31:0] M_imm32,
	 output M_regwrite
    );
	 
	 reg [31:0] Reg[0:10];
	 integer i;
	 
	 always @ (posedge clk) begin
		if (reset) begin
			for (i = 0; i < 10; i = i + 1) 
				Reg[i] <= 0;
		end
		else begin
			Reg[0] <= E_instr;
			Reg[1] <= E_pc;
			Reg[2] <= E_AO;
			Reg[3] <= E_rt_data;
			Reg[4] <= E_imm32;
			Reg[5] <= E_regwrite;
		end
	 end
	 
	 assign M_instr = Reg[0],
			  M_pc = Reg[1], 
			  M_AO = Reg[2],
			  M_rt_data = Reg[3],
			  M_imm32 = Reg[4],
			  M_regwrite = Reg[5];


endmodule
