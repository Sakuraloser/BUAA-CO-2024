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
	 input req,
	 input flush,
	 input stall,
	 input WE,
	 input [31:0] D_instr,
	 input [31:0] D_pc,
	 input [31:0] D_rs_data,
	 input [31:0] D_rt_data,
	 input [31:0] D_imm32,
	 input [4:0] D_ExcCode,
	 input [31:0] D_vpc,
	 input D_bd,
	 output reg [31:0] E_instr,
	 output reg [31:0] E_pc,
	 output reg [31:0] E_rs_data,
	 output reg [31:0] E_rt_data,
	 output reg [31:0] E_imm32,
	 output reg [4:0] E_ExcCode,
	 output reg [31:0] E_vpc,
	 output reg E_bd
    );
	 
	 always @ (posedge clk) begin
		if (reset || req || flush || stall) begin
			E_instr <= 0;
			E_pc <= (stall) ? D_pc : ((req) ? 32'h00004180 : 0);
			E_rs_data <= 0;
			E_rt_data <= 0;
			E_imm32 <= 0;
			E_ExcCode <= 0;
			E_bd <= stall ? D_bd : 0;
		end
		else if (WE) begin
			E_instr <= D_instr;
			E_pc <= D_pc;
			E_rs_data <= D_rs_data;
			E_rt_data <= D_rt_data;
			E_imm32 <= D_imm32;
			E_ExcCode <= D_ExcCode;
			E_bd <= D_bd;
		end
	 end

endmodule
