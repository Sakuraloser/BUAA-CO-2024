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
	 input [31:0] M_AO,
	 input M_regwrite,
	 output [31:0] W_instr,
	 output [31:0] W_pc,
	 output [31:0] W_rdata,
	 output [31:0] W_AO,
	 output W_regwrite
    );
	 
	 reg [31:0] Reg[0:10];
	 integer i;
	 
	 always @ (posedge clk) begin
		if (reset) begin
			for (i = 0; i < 10; i = i + 1) 
				Reg[i] <= 0;
		end
		else begin	
			Reg[0] <= M_instr;
			Reg[1] <= M_pc;
			Reg[2] <= M_rdata;
			Reg[3] <= M_AO;
			Reg[4] <= M_regwrite;
		end
	 end
	 
	 assign W_instr = Reg[0],
			  W_pc = Reg[1],
			  W_rdata = Reg[2],
			  W_AO = Reg[3],
			  W_regwrite = Reg[4];


endmodule
