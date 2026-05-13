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
    input reset,
	 input [31:0] i_inst_rdata, //i_inst_addr 对应的 32 位指令
    input [31:0] m_data_rdata,
    output [31:0] i_inst_addr, //
    output [31:0] m_data_addr,
    output [31:0] m_data_wdata,
    output [3 :0] m_data_byteen,
    output [31:0] m_inst_addr,
    output w_grf_we,
    output [4:0] w_grf_addr,
    output [31:0] w_grf_wdata,
    output [31:0] w_inst_addr
    );
	 
	 // 端口数据对应
	 assign 
		i_inst_addr = F_pc,
		m_data_addr = M_memaddr,
		m_inst_addr = M_pc,
		m_data_byteen = M_byteen,
		w_grf_we = W_regwrite,
		w_grf_addr = W_wreg,
		w_grf_wdata = W_wdata,
		w_inst_addr = W_pc;
	 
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
	// A3
	wire [31:0] E_A3, M_A3, W_A3;
	
	wire F_sign1, D_sign1, E_sign1, M_sign1, W_sign1;
	wire F_sign2, D_sign2, E_sign2, M_sign2, W_sign2;
	wire F_sign3, D_sign3, E_sign3, M_sign3, W_sign3;
	
	// Stall
	wire stall; //阻塞
	wire E_Start, E_Busy;
	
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
	
	// 读取端
	wire [4:0] 
		D_rs_addr, 
		D_rt_addr,
		E_rs_addr,
		E_rt_addr,
		M_rt_addr;
		
	// 写入端
	wire [4:0]
		E_wreg, 
		M_wreg,
		W_wreg;
		
	// GRF写使能
	wire 
		D_regwrite,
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
		.Start(E_Start),
		.Busy(E_Busy),
		.stall(stall)
		);
	
	// ifu
	wire PC_WE;
	wire [31:0] NPC;
	
	assign PC_WE = !stall;
	
	assign F_instr = i_inst_rdata;
	
	IFU F_ifu(
		.clk(clk),
		.reset(reset),
		.PC_WE(PC_WE),
		.npc(NPC),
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
	wire [2:0] D_NPCOp,
		  D_CMPOp;
	wire [4:0] D_rd_addr;
		  
	// EXT
	wire [31:0] D_zeroext, D_signext;
	
	assign D_imm32 = D_exttype ? D_zeroext : D_signext;
	
	// D_GRF               
	assign D_wreg_addr = D_regdst ? D_rd_addr : D_rt_addr;
	
	// CMP
	wire D_b_jump;
	
	wire D_regwrite_new = D_sign2 ? (D_b_jump ? 1 : 0) : D_regwrite;
	
	CTRL D_ctrl(
		.instr(D_instr),
		.rs(D_rs_addr), 
		.rt(D_rt_addr), 
		.rd(D_rd_addr), 
		.imm16(D_imm16), 
		.imm26(D_imm26), 
		.RegDst(D_regdst),
		.RegWrite(D_regwrite),
		.NPCOp(D_NPCOp),
		.CMPOp(D_CMPOp),
		.ExtendType(D_exttype),
		.Sign1(D_sign1),
		.Sign2(D_sign2),
		.Sign3(D_sign3)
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
		(D_rs_addr == M_wreg_new && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(D_rs_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		D_rs_data;
	assign D_fwd_rt_data = 
		(D_rt_addr == 0) ? 0 :
		(D_rt_addr == E_wreg && E_regwrite == 1 && E_T_new == 0) ? E_wdata :
		(D_rt_addr == M_wreg_new && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(D_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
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
		.D_regwrite(D_regwrite_new),
		.E_instr(E_instr),
		.E_pc(E_pc),
		.E_rs_data(E_rs_data),
		.E_rt_data(E_rt_data),
		.E_imm32(E_imm32),
		.E_regwrite(E_regwrite)
		);
		
	// E_ctrl
	wire E_ALUSrc, E_jal;
	wire [3:0] E_ALUOp;
	
	// ALU
	wire [31:0] E_A, E_B;
	
	assign E_wdata = (E_jal || E_sign2) ? E_pc + 8 : 0;
	
	// E_MDU
	wire E_HLSrc, E_A3Src;
	wire [2:0] E_MDUOp;
	wire [31:0] E_HI, E_LO, E_MO;
	
	assign E_MO = (E_HLSrc) ? E_HI : E_LO;
	
	CTRL E_ctrl(
		.instr(E_instr),
		.ALUSrc(E_ALUSrc),
		.ALUOp(E_ALUOp),
		.MemtoReg(E_MemtoReg),
		.GRF_wreg(E_wreg),
		.rs(E_rs_addr),
		.rt(E_rt_addr),
		.E_T_new(E_T_new),
		.Jal(E_jal),
		.Start(E_Start),
		.HLSrc(E_HLSrc),
		.MDUOp(E_MDUOp),
		.A3Src(E_A3Src),
		.Sign1(E_sign1),
		.Sign2(E_sign2),
		.Sign3(E_sign3)
		);
		
	assign E_fwd_rs_data = 
		(E_rs_addr == 0) ? 0 :
		(E_rs_addr == M_wreg_new && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(E_rs_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		E_rs_data;
	assign E_fwd_rt_data = 
		(E_rt_addr == 0) ? 0 :
		(E_rt_addr == M_wreg_new && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(E_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		E_rt_data;
	assign E_A = E_fwd_rs_data,
			 E_B = (E_ALUSrc) ? E_fwd_rt_data : E_imm32;
		
	ALU E_alu(
		.ALUOp(E_ALUOp),
		.A(E_A), 
		.B(E_B), 
		.res(E_AO)
		);
		
	MDU M_mdu(
		.clk(clk),
		.reset(reset),
		.MDUOp(E_MDUOp),
		.A1(E_fwd_rs_data),
		.A2(E_fwd_rt_data),
		.Start(E_Start),
		.Busy(E_Busy),
		.LO(E_LO),
		.HI(E_HI)
		);
		
	assign E_A3 = (E_A3Src) ? E_MO : E_AO;
	
	EM_REG EM_reg(
		.clk(clk),
		.reset(reset),
		.E_instr(E_instr),
		.E_pc(E_pc),
		.E_A3(E_A3),
		.E_imm32(E_imm32),
		.E_rt_data(E_fwd_rt_data),
		.E_regwrite(E_regwrite),
		.M_instr(M_instr),
		.M_pc(M_pc),
		.M_A3(M_A3),
		.M_imm32(M_imm32),
		.M_rt_data(M_rt_data),
		.M_regwrite(M_regwrite)
		);
		
	// DM
	wire M_memwrite, M_Jal;
	wire [1:0] M_MemOp;
	wire [2:0] M_BEOp;
	wire [3:0] M_byteen;
	wire [31:0] M_memaddr, M_memdata;
	
	assign M_memaddr = M_A3,
			 M_memdata = M_fwd_rt_data;
			 
	CTRL M_ctrl(
		.instr(M_instr),
		.MemWrite(M_memwrite),
		.MemtoReg(M_MemtoReg),
		.GRF_wreg(M_wreg),
		.rt(M_rt_addr),
		.M_T_new(M_T_new),
		.Jal(M_jal),
		.MemOp(M_MemOp),
		.BEOp(M_BEOp),
		.Sign1(M_sign1),
		.Sign2(M_sign2),
		.Sign3(M_sign3)
		);
		
	assign M_fwd_rt_data = 
		(M_rt_addr == 0) ? 0 :
		(M_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		M_rt_data;
		
	assign M_wdata = (M_jal || M_sign2) ? M_pc + 8 : M_A3;
	
	Memory M_mem(
		.memAddr(M_memaddr),
		.MemOp(M_MemOp),
		.memData(M_memdata),
		.memWdata(m_data_wdata),
		.byteen(M_byteen)
		);
	
	BE M_be(
		.A(M_memaddr[1:0]),
		.Din(m_data_rdata),
		.BEOp(M_BEOp),
		.Dout(M_rdata)
		);
	
	wire [4:0] M_wreg_new = (M_sign3) ? ((M_fwd_rt_data < M_rdata) ? 5'd5 : 5'd4) : M_wreg;
	
	MW_REG MW_reg(
		.clk(clk),
		.reset(reset),
		.M_instr(M_instr),
		.M_pc(M_pc),
		.M_A3(M_A3),
		.M_rdata(M_rdata),
		.M_regwrite(M_regwrite),
		.M_wreg(M_wreg_new),
		.W_instr(W_instr),
		.W_pc(W_pc),
		.W_A3(W_A3),
		.W_rdata(W_rdata),
		.W_regwrite(W_regwrite),
		.W_wreg(W_wreg)
		);
		
	// W_ctrl
	wire W_regdst, W_jal;
	wire [4:0] W_rt_addr, W_rd_addr;
	
	// D_GRF
	assign W_wdata = (W_jal || W_sign2) ? W_pc + 8 :
						  W_MemtoReg == 0 ? W_A3 :
						  W_rdata;
	
	CTRL W_ctrl(
		.instr(W_instr),
		.rt(W_rt_addr),
		.rd(W_rd_addr),
		.RegDst(W_regdst),
		.MemtoReg(W_MemtoReg),
		.Jal(W_jal),
		.W_T_new(W_T_new),
		.Sign1(W_sign1),
		.Sign2(W_sign2),
		.Sign3(W_sign3)
		);
		
endmodule
