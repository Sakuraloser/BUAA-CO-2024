`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:22:28 11/06/2024 
// Design Name: 
// Module Name:    MW_REG 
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
module MW_REG(
    input clk,
    input reset,
	 input [31:0] M_instr,
	 input [31:0] M_pc,
	 input [31:0] M_rdata,
	 input [31:0] M_A3,
	 input M_regwrite,
	 input [4:0] M_wreg,
	 output reg[31:0] W_instr,
	 output reg [31:0] W_pc,
	 output reg [31:0] W_rdata,
	 output reg [31:0] W_A3,
	 output reg W_regwrite,
	 output reg [4:0] W_wreg
    );
	 
	 always @ (posedge clk) begin
		if (reset) begin
			W_instr <= 0;
			W_pc <= 0;
			W_rdata <= 0;
			W_A3 <= 0;
			W_regwrite <= 0;
			W_wreg <= 0;
		end
		else begin	
			W_instr <= M_instr;
			W_pc <= M_pc;
			W_rdata <= M_rdata;
			W_A3 <= M_A3;
			W_regwrite <= M_regwrite;
			W_wreg <= M_wreg;
		end
	 end

endmodule
