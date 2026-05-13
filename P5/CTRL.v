`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:58:20 10/29/2024 
// Design Name: 
// Module Name:    ctrl 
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
module CTRL(
    input [31:0] instr,
	 output [5:0] op,
	 output [4:0] rs,
	 output [4:0] rt,
	 output [4:0] rd,
	 output [5:0] func,
	 output [15:0] imm16,
	 output [25:0] imm26,
	 output RegDst,
    output MemtoReg,
    output ALUSrc,
    output MemWrite,
    output RegWrite,
    output ExtendType,
	 output Jal,
    output [2:0] NPCOp,
	 output [3:0] ALUOp,
	 output [2:0] CMPOp,
	 output [1:0] D_T_use_rs,
	 output [1:0] D_T_use_rt,
	 output [1:0] E_T_new,
	 output [1:0] M_T_new,
	 output [1:0] W_T_new,
	 output [4:0] GRF_wreg,
	 output Byteen,
	 output Sign1,
	 output Sign2,
	 output Sign3
    );
	 
	 assign op = instr[31:26],
			  rs = jal ? `ra : instr[25:21],
			  rt = instr[20:16],
			  rd = instr[15:11],
			  func = instr[5:0],
			  imm16 = instr[15:0],
			  imm26 = instr[25:0];
	
    wire R = (op == `op_R);	
	 wire add = (op == `op_R && func == `func_add);
	 wire sub = (op == `op_R && func == `func_sub);
	 wire ori = (op == `op_ori);
	 wire lui = (op == `op_lui);
	 wire beq = (op == `op_beq);
	 wire lw = (op == `op_lw);
	 wire sw = (op == `op_sw);
	 wire lb = (op == `op_lb);
	 wire sb = (op == `op_sb);
	 wire jal = (op== `op_jal);
	 wire jr = (op == `op_R && func == `func_jr);
	 wire sign1 = (op == 6'b000001 && rt == 5'b10000);
	 wire sign2 = (op == `op_R && func == 6'b001001);
	 wire sign3 = (op == `op_R && func == 6'b111111);
	 
	 assign RegDst = (R) ? 1 : 0,
			  MemtoReg = (lw || lb) ? 1 : 0,
			  ALUSrc = (R || beq) ? 0 : 1,
			  MemWrite = (sw || sb) ? 1 : 0,
			  RegWrite = (add || sub || ori || lui || lw || lb || jal || sign1 || sign2 || sign3) ? 1 : 0,
			  ExtendType = (ori || lui) ? 1 : 0,
			  Jal = jal? 1 : 0,
			  Byteen = (lb || sb) ? 1 : 0,
			  Sign1 = sign1,
			  Sign2 = sign2, 
			  Sign3 = sign3;
			  
	 assign GRF_wreg = (jal || sign1) ? `ra :
							 RegDst ? rd : 
							 rt;
	
	 assign NPCOp = beq ? `NPCbeq :
						 jal ? `NPCjal :
						 (jr || sign2) ? `NPCjr :
						 sign1 ? `NPCsign1 :
						 `NPCcommon;
	 
	 assign ALUOp = (add || lw || sw || lb || sb) ? `ALUadd :
						 sub ? `ALUsub :
						 ori ? `ALUor :
						 lui ? `ALUlui :
						 sign1 ? `ALUsign1 :
						 sign2 ? `ALUsign2 :
						 sign3 ? `ALUsign3 :
						 0;
	 
	assign CMPOp = (beq) ? `CMPbeq :
						(sign1) ? `CMPsign1 :
						0;
	 
	 assign D_T_use_rs = (beq || jal || jr || sign1 || sign2) ? `T_use_NPC :
								(add || sub || ori || lui || lw || sw || lb || sb || sign3) ? `T_use_ALU :
								`T_use_Write;
	 assign D_T_use_rt = (beq) ? `T_use_NPC :
								(add || sub || sign3) ? `T_use_ALU :
								(sw || sb) ? `T_use_DM :
								`T_use_Write;
	 assign E_T_new = (add || sub || ori || lui || sign3) ? 2'b01 :
							(lw || lb) ? 2'b10 :
							2'b00;
	 assign M_T_new = (lw || lb) ? 2'b01 :
							2'b00;
	 assign W_T_new = 2'b00;					

endmodule
