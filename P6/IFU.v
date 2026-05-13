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
	 output reg [31:0] pc
    );

	 always @ (posedge clk) begin
		if(reset)
			pc <= 32'h3000;
		else if (PC_WE) begin
			pc <= npc;
		end
	 end
	
endmodule
