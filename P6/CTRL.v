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
	 output [2:0] CMPOp,
	 output Jal,
    output [2:0] NPCOp,
	 output [3:0] ALUOp,
	 output [2:0] MDUOp,
	 output [1:0] D_T_use_rs,
	 output [1:0] D_T_use_rt,
	 output [1:0] E_T_new,
	 output [1:0] M_T_new,
	 output [1:0] W_T_new,
	 output [4:0] GRF_wreg,
	 output [3:0] Byteen,
	 output [1:0] MemOp,
	 output mdu,
	 output [2:0] BEOp,
	 output Start,
	 output HLSrc,
	 output A3Src,
	 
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
	 // cal_r
	 wire add = (op == `op_R && func == `func_add);
	 wire sub = (op == `op_R && func == `func_sub);
	 wire _and = (op == `op_R && func == `func_and);
	 wire _or = (op == `op_R && func == `func_or);
	 wire slt = (op == `op_R && func == `func_slt);
	 wire sltu = (op == `op_R && func == `func_sltu);
	 // cal_i
	 wire ori = (op == `op_ori);
	 wire lui = (op == `op_lui);
	 wire addi = (op == `op_addi);
	 wire andi = (op == `op_andi);
	 // load
	 wire lw = (op == `op_lw);
	 wire lb = (op == `op_lb);
	 wire lh = (op == `op_lh);
	 // store
	 wire sw = (op == `op_sw);
	 wire sb = (op == `op_sb);
	 wire sh = (op == `op_sh);
	 // b_jump
	 wire beq = (op == `op_beq);
	 wire bne = (op == `op_bne);
	 // j
	 wire jal = (op== `op_jal);
	 wire jr = (op == `op_R && func == `func_jr);
	 // md
	 wire mult = (op == `op_R && func == `func_mult);
	 wire multu = (op == `op_R && func == `func_multu);
	 wire div = (op == `op_R && func == `func_div);
	 wire divu = (op == `op_R && func == `func_divu);
	 // mf
	 wire mflo = (op == `op_R && func == `func_mflo);
	 wire mfhi = (op == `op_R && func == `func_mfhi);
	 // mt
	 wire mtlo = (op == `op_R && func == `func_mtlo);
	 wire mthi = (op == `op_R && func == `func_mthi);
	 
	 wire sign1 = (op == `op_R && func == 6'b001010);
	 wire sign2 = (op == `op_R && func == 6'b110001);
	 wire sign3 = (op == 6'b101010);
	 
	 // type 
	 wire cal_r = (add | sub | _and | _or | slt | sltu);
	 wire cal_i = (ori | lui | addi | andi);
	 wire load = (lw | lb | lh);
	 wire store = (sw | sb | sh);
	 wire b_jump = (beq | bne);
	 wire md = (mult | multu | div | divu);
	 wire mf = (mflo | mfhi);
	 wire mt = (mtlo | mthi);
	 
	 assign RegDst = cal_r | mf,
			  MemtoReg = load | sign3,
			  ALUSrc = cal_r,
			  MemWrite = store,
			  RegWrite = cal_r | cal_i | load | jal | mf | sign3,
			  ExtendType = ori | lui | andi,
			  Jal = jal? 1 : 0;
	 assign Sign1 = sign1,
			  Sign2 = sign2, 
			  Sign3 = sign3;
	 assign CMPOp = beq ? `CMPbeq :
						 bne ? `CMPbne :
						 sign2 ? `CMPsign2 :
						 0;
	 
	 assign GRF_wreg = (jal || sign2) ? `ra : 
							 RegDst ? rd : 
							 rt;
	
	 assign NPCOp = b_jump ? `NPCb_jump :
						 jal ? `NPCjal :
						 jr ? `NPCjr :
						 sign2 ? `NPCsign2 :
						 `NPCcommon;
	 
	 assign ALUOp = (add || load || store || addi) ? `ALUadd :
						 (sub) ? `ALUsub :
						 (ori || _or) ? `ALUor :
						 (andi || _and) ? `ALUand :
						 (lui) ? `ALUlui :
						 (slt) ? `ALUslt :
						 (sltu) ? `ALUsltu :
						 (sign1) ? `ALUsign1 :
						 (sign2) ? `ALUsign2 :
						 (sign3) ? `ALUsign3 :
						 0;
						 
	 assign D_T_use_rs = (b_jump || jal || jr || sign2) ? `T_use_NPC :
								(cal_r || cal_i || load || store || mt || md || sign1 || sign3) ? `T_use_ALU :
								`T_use_Write;
	 assign D_T_use_rt = (b_jump || sign2) ? `T_use_NPC :
								(cal_r || md || sign1) ? `T_use_ALU :
								(store || sign3) ? `T_use_DM :
								`T_use_Write;
	 assign E_T_new = (cal_r || cal_i || mf) ? 2'b01 :
							(load || sign3) ? 2'b10 :
							2'b00;
	 assign M_T_new = (load || sign3) ? 2'b01 :
							2'b00;
	 assign W_T_new = 2'b00;	
	 
	 // Bytes
	 assign MemOp = (sw) ? `Memword :
						 (sh) ? `Memhalf :
						 (sb) ? `Membyte :
						 0;
	 
	 assign BEOp = (lb) ? `BEbyte_signed :
						(lh) ? `BEhalf_signed :
						`BEnone;
	 
	 // mdu
	 assign mdu = (md | mt | mf | sign1);
	 assign Start = (md | sign1);
	 assign HLSrc = mfhi;
	 assign A3Src = mf;
	 
	 assign MDUOp = (mult) ? `MDUmult :
						 (multu) ? `MDUmultu :
						 (div) ? `MDUdiv :
						 (divu) ? `MDUdivu :
						 (mtlo) ? `MDUmtlo :
						 (mthi) ? `MDUmthi :
						 (sign1) ? `MDUsign1 :
						 0;
endmodule
