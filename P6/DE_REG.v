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
	 output reg [31:0] E_instr,
	 output reg [31:0] E_pc,
	 output reg [31:0] E_rs_data,
	 output reg [31:0] E_rt_data,
	 output reg [31:0] E_imm32,
	 output reg E_regwrite
    );
	 
	 always @ (posedge clk) begin
		if (reset || flush) begin
			E_instr <= 0;
			E_pc <= 0;
			E_rs_data <= 0;
			E_rt_data <= 0;
			E_imm32 <= 0;
			E_regwrite <= 0;
		end
		else if (WE) begin
			E_instr <= D_instr;
			E_pc <= D_pc;
			E_rs_data <= D_rs_data;
			E_rt_data <= D_rt_data;
			E_imm32 <= D_imm32;
			E_regwrite <= D_regwrite;
		end
	 end
	 
endmodule
