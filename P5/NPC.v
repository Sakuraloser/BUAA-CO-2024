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
`include "constant.v"
module NPC(
    input [31:0] F_pc,
	 input [31:0] D_pc,
	 input [25:0] imm26,
    input [31:0] imm32,
	 input [31:0] rs_data,
    input [2:0] NPCOp,
	 input b_jump,
    output reg [31:0] npc,
	 output [31:0] rss
    );
	 
	 assign rss = F_pc + 4;
	 
	 always @ * begin
		case(NPCOp)
			`NPCbeq: begin
				if (b_jump) begin
					npc = D_pc + 4 + (imm32 << 2);
				end
				else begin
					npc = F_pc + 4;
				end
			end
			`NPCjal: begin
				npc = {D_pc[31:28], imm26, 2'b0};
			end
			`NPCjr: begin
				npc = rs_data;
			end
			`NPCsign1: begin
				if (b_jump) begin
					npc = D_pc + 4 + (imm32 << 2);
				end
				else begin
					npc = F_pc + 4;
				end
			end
			default: begin
				npc = F_pc + 4;
			end
		endcase
	 end
	 
endmodule
