`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:41:57 10/29/2024 
// Design Name: 
// Module Name:    IFC 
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
module IFU(
	 input clk,
	 input reset,
	 input req,
	 input D_eret,
	 input PC_WE,
	 input [31:0] npc,
	 input [31:0] epc,
	 output [31:0] pc,
	 output ExcAdEL
    );
	 
	 assign pc = (D_eret & PC_WE) ? epc : tmp_pc;
	 
	 reg [31:0] tmp_pc;
	 always @ (posedge clk) begin
		if(reset)
			tmp_pc <= 32'h3000;
		else if (PC_WE | req) begin
			tmp_pc <= npc;
		end
	 end
	 
	assign ExcAdEL = 
		((pc[1:0] != 2'b00) | !(pc >= `addr_inst_low && pc <= `addr_inst_high)) & !D_eret; 
	
endmodule
