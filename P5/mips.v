`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:25:58 10/29/2024 
// Design Name: 
// Module Name:    mips 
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
module mips(
    input clk,
    input reset
    );
	
	// instr
	wire [31:0] F_instr, D_instr, E_instr, M_instr, W_instr;
	// pc
	wire [31:0] F_pc, D_pc, E_pc, M_pc, W_pc;
	// rs_data
	wire [31:0] F_rs_data, D_rs_data, E_rs_data, M_rs_data, W_rs_data;
	// rt_data
	wire [31:0] F_rt_data, D_rt_data, E_rt_data, M_rt_data, W_rt_data;
	// imm32
	wire [31:0] F_imm32, D_imm32, E_imm32, M_imm32, W_imm32;
	// AO
	wire [31:0] F_AO, D_AO, E_AO, M_AO, W_AO;
	// rdata
	wire [31:0] F_rdata, D_rdata, E_rdata, M_rdata, W_rdata;
	// wdata
	wire [31:0] F_wdata, D_wdata, E_wdata, M_wdata, W_wdata;
	
	// Stall
	wire stall; //阻塞
	
	wire 
		FD_flush, 
		DE_fluse,
		EM_flush,
		MW_flush;
	wire
		FD_WE,
		DE_WE,
		EM_WE,
		MW_WE;
		
	assign 
		FD_flush = 0,
		DE_flush = stall,
		EM_flush = 0,
		MW_flush = 0;
	assign 
		FD_WE = !stall,
		DE_WE = 1,
		EM_WE = 1,
		MW_WE = 1;
	
	// 转发
	
	// 读取�
	wire [4:0] 
		D_rs_addr, 
		D_rt_addr,
		E_rs_addr,
		E_rt_addr,
		M_rt_addr;
		
	// 写入�
	wire [4:0]
		E_wreg, 
		M_wreg,
		W_wreg;
		
	// GRF写使�
	wire 
		E_regwrite, 
		M_regwrite, 
		W_regwrite; 
	
	// DM使能
	wire 
		E_MemtoReg, 
		M_MemtoReg,
		W_MemtoReg;
	
	// 转发后的数据
	 wire [31:0] 
		D_fwd_rs_data,
		D_fwd_rt_data,
		E_fwd_rs_data,
		E_fwd_rt_data,
		M_fwd_rt_data;
	// Tnew
	wire [1:0] E_T_new, M_T_new, W_T_new;
		
	// 写入数据
	
	Stall _stall(
		.D_instr(D_instr),
		.E_instr(E_instr),
		.M_instr(M_instr),
		.W_instr(W_instr),
		.stall(stall)
		);
	
	// ifu
	wire PC_WE;
	wire [31:0] NPC;
	
	assign PC_WE = !stall;
	
	IFU F_ifu(
		.clk(clk),
		.reset(reset),
		.PC_WE(PC_WE),
		.npc(NPC),
		.instr(F_instr),
		.pc(F_pc)
		);
			  
	FD_REG FD_reg(
		.clk(clk),
		.reset(reset),
		.flush(FD_flush),
		.WE(FD_WE),
		.D_instr(D_instr),
		.F_instr(F_instr),
		.D_pc(D_pc),
		.F_pc(F_pc)
		);
	
	wire [15:0] D_imm16;
	wire [25:0] D_imm26;
	
	//	D_ctrl
	wire D_exttype,
		  D_regdst;
	wire [2:0] D_NPCOp, D_CMPOp;
	wire [4:0] D_rd_addr;
		  
	// EXT
	wire [31:0] D_zeroext, D_signext;
	
	assign D_imm32 = D_exttype ? D_zeroext : D_signext;
	
	// D_GRF               
	assign D_wreg_addr = D_regdst ? D_rd_addr : D_rt_addr;
	
	// CMP
	wire D_b_jump;
	
	CTRL D_ctrl(
		.instr(D_instr),
		.rs(D_rs_addr), 
		.rt(D_rt_addr), 
		.rd(D_rd_addr), 
		.imm16(D_imm16), 
		.imm26(D_imm26), 
		.RegDst(D_regdst),
		.NPCOp(D_NPCOp),
		.CMPOp(D_CMPOp),
		.ExtendType(D_exttype)
	);
	EXT D_ext(
		.imm16(D_imm16),
		.zeroext(D_zeroext), 
		.signext(D_signext)
		);
	GRF D_grf(
		.clk(clk),
		.reset(reset),
		.reg1(D_rs_addr),
		.reg2(D_rt_addr),
		.rdata1(D_rs_data),
		.rdata2(D_rt_data),
		.pc(W_pc),
		.regwrite(W_regwrite),
		.wreg(W_wreg),
		.wdata(W_wdata)
		);
	
	assign D_fwd_rs_data = 
		(D_rs_addr == 0) ? 0 :
		(D_rs_addr == E_wreg && E_regwrite == 1 && E_T_new == 0) ? E_wdata :
		(D_rs_addr == M_wreg && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		D_rs_data;
	assign D_fwd_rt_data = 
		(D_rt_addr == 0) ? 0 :
		(D_rt_addr == E_wreg && E_regwrite == 1 && E_T_new == 0) ? E_wdata :
		(D_rt_addr == M_wreg && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		D_rt_data;
	
	CMP D_cmp(
		.rs(D_fwd_rs_data),
		.rt(D_fwd_rt_data),
		.CMPOp(D_CMPOp),
		.b_jump(D_b_jump)
		);
	NPC D_npc(
		.F_pc(F_pc), 
		.D_pc(D_pc),
		.imm26(D_imm26), 
		.imm32(D_signext), 
		.rs_data(D_fwd_rs_data),
		.b_jump(D_b_jump),
		.NPCOp(D_NPCOp),
		.npc(NPC)
		);
	
	DE_REG DE_reg(
		.clk(clk),
		.reset(reset),
		.WE(DE_WE),
		.flush(DE_flush),
		.D_instr(D_instr),
		.D_pc(D_pc),
		.D_rs_data(D_fwd_rs_data),
		.D_rt_data(D_fwd_rt_data),
		.D_imm32(D_imm32),
		.E_instr(E_instr),
		.E_pc(E_pc),
		.E_rs_data(E_rs_data),
		.E_rt_data(E_rt_data),
		.E_imm32(E_imm32)
		);
		
	// E_ctrl
	wire E_ALUSrc, E_jal, E_sign1, E_sign2, E_sign3;
	wire [3:0] E_ALUOp;
	
	// ALU
	wire [31:0] E_A, E_B;
	
	assign E_wdata = (E_jal || E_sign1 || E_sign2) ? E_pc + 8 : 0;
			 
	CTRL E_ctrl(
		.instr(E_instr),
		.ALUSrc(E_ALUSrc),
		.ALUOp(E_ALUOp),
		.RegWrite(E_regwrite),
		.MemtoReg(E_MemtoReg),
		.GRF_wreg(E_wreg),
		.rs(E_rs_addr),
		.rt(E_rt_addr),
		.E_T_new(E_T_new),
		.Jal(E_jal),
		.Sign1(E_sign1),
		.Sign2(E_sign2),
		.Sign3(E_sign3)
		);
		
	assign E_fwd_rs_data = 
		(E_rs_addr == 0) ? 0 :
		(E_rs_addr == M_wreg && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(E_rs_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		E_rs_data;
	assign E_fwd_rt_data = 
		(E_rt_addr == 0) ? 0 :
		(E_rt_addr == M_wreg && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(E_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		E_rt_data;
	assign E_A = E_fwd_rs_data,
			 E_B = (E_ALUSrc == 0) ? E_fwd_rt_data : E_imm32;
		
	ALU E_alu(
		.ALUOp(E_ALUOp),
		.A(E_A), 
		.B(E_B),
		.res(E_AO)
		);
	
	EM_REG EM_reg(
		.clk(clk),
		.reset(reset),
		.E_instr(E_instr),
		.E_pc(E_pc),
		.E_AO(E_AO),
		.E_imm32(E_imm32),
		.E_rt_data(E_fwd_rt_data),
		.M_instr(M_instr),
		.M_pc(M_pc),
		.M_AO(M_AO),
		.M_imm32(M_imm32),
		.M_rt_data(M_rt_data)
		);
		
	// DM
	wire M_memwrite, M_Jal, M_byteen, M_sign1, M_sign2, M_sign3;
	wire [31:0] M_addr, M_memdata;
	
	assign M_addr = M_AO,
			 M_memdata = M_fwd_rt_data;
			 
	CTRL M_ctrl(
		.instr(M_instr),
		.MemWrite(M_memwrite),
		.RegWrite(M_regwrite),
		.MemtoReg(M_MemtoReg),
		.GRF_wreg(M_wreg),
		.rt(M_rt_addr),
		.M_T_new(M_T_new),
		.Jal(M_jal),
		.Byteen(M_byteen),
		.Sign1(M_sign1),
		.Sign2(M_sign2),
		.Sign3(M_sign3)
		);
		
	assign M_fwd_rt_data = 
		(M_rt_addr == 0) ? 0 :
		(M_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		M_rt_data;
		
	assign M_wdata = (M_jal || M_sign1 || M_sign2) ? M_pc + 8 : M_AO;
		
	DM M_dm(
		.reset(reset), 
		.clk(clk), 
		.memWrite(M_memwrite), 
		.pc(M_pc),
	   .memAddr(M_addr), 
		.memData(M_memdata), 
		.Byteen(M_byteen),
		.rData(M_rdata)
		);
		
	MW_REG MW_reg(
		.clk(clk),
		.reset(reset),
		.M_instr(M_instr),
		.M_pc(M_pc),
		.M_AO(M_AO),
		.M_rdata(M_rdata),
		.W_instr(W_instr),
		.W_pc(W_pc),
		.W_AO(W_AO),
		.W_rdata(W_rdata)
		);
		
	// W_ctrl
	wire W_regdst, W_jal, W_sign1, W_sign2, W_sign3;
	wire [4:0] W_rt_addr, W_rd_addr;
	
	// D_GRF
	assign W_wdata = (W_jal || W_sign1 || W_sign2) ? W_pc + 8 :
						  W_MemtoReg == 0 ? W_AO :
						  W_rdata;
	
	CTRL W_ctrl(
		.instr(W_instr),
		.rt(W_rt_addr),
		.rd(W_rd_addr),
		.RegDst(W_regdst),
		.MemtoReg(W_MemtoReg),
		.RegWrite(W_regwrite),
		.Jal(W_jal),
		.GRF_wreg(W_wreg),
		.W_T_new(W_T_new),
		.Sign1(W_sign1),
		.Sign2(W_sign2),
		.Sign3(W_sign3)
		);
		
endmodule
