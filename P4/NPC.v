`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:17:12 10/29/2024 
// Design Name: 
// Module Name:    NPC 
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
module NPC(
    input [31:0] pc,
	 input [25:0] imm26,
    input [31:0] imm32,
	 input [31:0] gprRs,
    input [2:0] NPCOp,
	 input zero,
    output [31:0] npc
    );
	 
	 parameter NPCcommon = 3'b00,
				  NPCbeq = 3'b001,
				  NPCjal = 3'b010,
				  NPCjr = 3'b011,
				  NPCsign1 = 3'b100;
	 
	 assign npc = (NPCOp == NPCbeq && zero) ?  pc + 4 + (imm32 << 2) :
					  (NPCOp == NPCjal) ? {pc[31:28], imm26, 2'b0} :
					  (NPCOp == NPCjr) ? gprRs :
					  (NPCOp == NPCsign1 && zero) ?  pc + 4 + (imm32 << 2) :
					  pc + 4;
	 
endmodule
