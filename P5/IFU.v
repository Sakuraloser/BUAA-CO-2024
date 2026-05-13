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
module IFU(
	 input clk,
	 input reset,
	 input PC_WE,
	 input [31:0] npc,
	 output [31:0] instr,
	 output reg [31:0] pc
    );

	 reg [31:0] rom[0:4095];
	 
	 always @ * begin
		if (reset) begin
			$readmemh("code.txt", rom);
		end
	 end
	 
	 always @ (posedge clk) begin
		if(reset)
			pc <= 32'h3000;
		else if (PC_WE) begin
			pc <= npc;
		end
	 end

	 wire [31:0] addr;
	 assign addr = (pc - 32'h3000) >> 2;
	 assign instr = rom[addr];
	
endmodule
