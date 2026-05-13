`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:54:47 11/05/2024 
// Design Name: 
// Module Name:    DE_REG 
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
module DE_REG(
	 input clk,
    input reset,
	 input flush,
	 input WE,
	 input [31:0] D_instr,
	 input [31:0] D_pc,
	 input [31:0] D_rs_data,
	 input [31:0] D_rt_data,
	 input [31:0] D_imm32,
	 input D_regwrite,
	 output [31:0] E_instr,
	 output [31:0] E_pc,
	 output [31:0] E_rs_data,
	 output [31:0] E_rt_data,
	 output [31:0] E_imm32,
	 output E_regwrite
    );
	 
	 reg [31:0] Reg[0:5];
	 integer i;
	 
	 always @ (posedge clk) begin
		if (reset || flush) begin
			for (i = 0; i < 6; i = i + 1) 
				Reg[i] <= 0;
		end
		else if (WE) begin
			Reg[0] <= D_instr;
			Reg[1] <= D_pc;
			Reg[2] <= D_rs_data;
			Reg[3] <= D_rt_data;
			Reg[4] <= D_imm32;
			Reg[5] <= D_regwrite;
		end
	 end
	 
	 assign E_instr = Reg[0],
			  E_pc = Reg[1], 
			  E_rs_data = Reg[2],
			  E_rt_data = Reg[3],
			  E_imm32 = Reg[4],
			  E_regwrite = Reg[5];

endmodule
