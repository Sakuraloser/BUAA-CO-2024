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
	 input req,
	 input [31:0] E_instr,
	 input [31:0] E_pc,
	 input [31:0] E_A3,
	 input [31:0] E_rt_data,
	 input [31:0] E_imm32,
	 input [4:0] E_ExcCode,
	 input [31:0] E_vpc,
	 input E_bd,
	 output reg [31:0] M_instr,
	 output reg [31:0] M_pc,
	 output reg [31:0] M_A3,
	 output reg [31:0] M_rt_data,
	 output reg [31:0] M_imm32,
	 output reg [4:0] M_ExcCode,
	 output reg [31:0] M_vpc,
	 output reg M_bd
    );
	 
	 always @ (posedge clk) begin
		if(reset || req) begin
			M_instr <= 0;
			M_pc <= (req) ? 32'h00004180 : 0;
			M_A3 <= 0;
			M_rt_data <= 0;
			M_imm32 <= 0;
			M_ExcCode <= 0;
			M_vpc <= 0;
			M_bd <= 0;
		end
		else begin
			M_instr <= E_instr;
			M_pc <= E_pc;
			M_A3 <= E_A3;
			M_rt_data <= E_rt_data;
			M_imm32 <= E_imm32;
			M_ExcCode <= E_ExcCode;
			M_vpc <= E_vpc;
			M_bd <= E_bd;
		end
	 end


endmodule
