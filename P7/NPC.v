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
	 input clk,
    input [31:0] F_pc,
	 input [31:0] D_pc,
	 input [25:0] imm26,
    input [31:0] imm32,
	 input [31:0] rs_data,
    input [2:0] NPCOp,
	 input b_jump,
    output reg [31:0] npc,
	 
	 input [31:0] epc,
	 input req,
	 input eret
    );
	 
	 always @ * begin
		if (req) begin
			npc <= 32'h00004180;
		end
		else if (eret) begin
			npc <= epc + 4;
		end
		else begin
			case(NPCOp)
				`NPCb_jump: begin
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
				default: begin
					npc = F_pc + 4;
				end
			endcase
		end
	 end
	 
endmodule
