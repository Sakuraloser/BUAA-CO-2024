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
module CPU(
    input clk,                    // 时钟信号
    input reset,                  // 同步复位信号

    output [31:0] i_inst_addr,    // IM 读取地址（取指 PC）
    input  [31:0] i_inst_rdata,   // IM 读取数据

    output [31:0] m_data_addr,    // DM 读写地址
    input  [31:0] m_data_rdata,   // DM 读取数据
    output [31:0] m_data_wdata,   // DM 待写入数据
    output [3 :0] m_data_byteen,  // DM 字节使能信号

    output [31:0] m_inst_addr,    // M 级 PC

    output w_grf_we,              // GRF 写使能信号
    output [4 :0] w_grf_addr,     // GRF 待写入寄存器编号
    output [31:0] w_grf_wdata,    // GRF 待写入数据

    output [31:0] w_inst_addr,     // W 级 PC
	 
	 input [5:0] HWInt, // 外部中断
	 output IntReq,
	 output [31:0] macroscopic_pc

);
	 
	 // 端口数据对应
	 assign 
		i_inst_addr = F_pc,
		m_inst_addr = M_pc,
		m_data_byteen = M_wd_en ? 4'b1111 : (req ? 4'b0000 : M_byteen),
		m_data_addr = M_wd_en ? addr_wd : M_memaddr,
		m_data_wdata = M_wd_en ? value_wd : M_data_wdata,
		w_grf_we = W_regwrite,
		w_grf_addr = W_wreg,
		w_grf_wdata = W_wdata,
		w_inst_addr = W_pc,
		macroscopic_pc = M_pc;
	 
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
	// ExcCode
	wire [4:0] F_ExcCode, D_ExcCode, E_ExcCode, M_ExcCode, W_ExcCode;
	// EXcCode_new
	wire [4:0] F_ExcCode_new, D_ExcCode_new, E_ExcCode_new, M_ExcCode_new, W_ExcCode_new;
	// epc
	wire [31:0] F_vpc, D_vpc, E_vpc, M_vpc, W_vpc;
	// bd
	wire F_bd, D_bd, E_bd, M_bd, W_bd;
	wire D_eret, M_eret;
	wire [31:0] M_data_cp0, W_data_cp0;
	
	wire [31:0] addr_wd, value_wd;
	
	// Stall
	wire stall, req; //阻塞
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
		E_regwrite, 
		M_regwrite, 
		W_regwrite; 
	
	// DM使能
	wire 
		E_MemtoReg, 
		M_MemtoReg;
	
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
	wire [31:0] NPC, epc;
	
	assign PC_WE = !stall;
	
	assign F_instr = (F_ExcAdEL) ? 0 : i_inst_rdata;
	
	wire [2:0] D_NPCOp;
	wire F_ExcAdEL;
	assign F_ExcCode = (F_ExcAdEL) ? `ExcAdEL : `ExcNone; 
	assign F_bd = (D_NPCOp != `NPCcommon); 
	
	IFU F_ifu(
		.clk(clk),
		.reset(reset),
		.req(req),
		.D_eret(D_eret),
		.PC_WE(PC_WE),
		.npc(NPC),
		.epc(epc),
		.pc(F_pc),
		.ExcAdEL(F_ExcAdEL)
		);
			  
	FD_REG FD_reg(
		.clk(clk),
		.reset(reset),
		.req(req),
		.flush(FD_flush),
		.WE(FD_WE),
		.F_instr(F_instr),
		.F_pc(F_pc),
		.F_ExcCode(F_ExcCode),
		.F_bd(F_bd),
		.D_pc(D_pc),
		.D_instr(D_instr),
		.D_ExcCode(D_ExcCode),
		.D_bd(D_bd)
		);
	
	wire [15:0] D_imm16;
	wire [25:0] D_imm26;
	
	//	D_ctrl
	wire D_exttype, D_regdst, D_unknown;
	wire [2:0] D_CMPOp;
	wire [4:0] D_rd_addr;
		  
	// EXT
	wire [31:0] D_zeroext, D_signext;
	
	assign D_imm32 = D_exttype ? D_zeroext : D_signext;
	
	// D_GRF               
	assign D_wreg_addr = D_regdst ? D_rd_addr : D_rt_addr;
	
	// CMP
	wire D_b_jump;
	
	assign D_ExcCode_new = (|D_ExcCode) ? D_ExcCode :
								  (D_unknown) ? `ExcRI : 
									`ExcNone;
	
	wire [31:0] D_instr_new = (D_unknown) ? 0 : D_instr;
	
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
		.ExtendType(D_exttype),
		.unknown(D_unknown),
		.eret(D_eret)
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
		(D_rs_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		D_rs_data;
	assign D_fwd_rt_data = 
		(D_rt_addr == 0) ? 0 :
		(D_rt_addr == E_wreg && E_regwrite == 1 && E_T_new == 0) ? E_wdata :
		(D_rt_addr == M_wreg && M_regwrite == 1 && M_T_new == 0) ? M_wdata :
		(D_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		D_rt_data;
	
	CMP D_cmp(
		.rs(D_fwd_rs_data),
		.rt(D_fwd_rt_data),
		.CMPOp(D_CMPOp),
		.b_jump(D_b_jump)
		);
	NPC D_npc(
		.clk(clk), 
		.F_pc(F_pc), 
		.D_pc(D_pc),
		.imm26(D_imm26), 
		.imm32(D_signext), 
		.rs_data(D_fwd_rs_data),
		.b_jump(D_b_jump),
		.NPCOp(D_NPCOp),
		.npc(NPC),
		.req(req),
		.eret(D_eret),
		.epc(epc)
		);
	
	DE_REG DE_reg(
		.clk(clk),
		.reset(reset),
		.stall(stall),
		.WE(DE_WE),
		.flush(DE_flush),
		.req(req),
		
		.D_instr(D_instr_new),
		.D_pc(D_pc),
		.D_rs_data(D_fwd_rs_data),
		.D_rt_data(D_fwd_rt_data),
		.D_imm32(D_imm32),
		.D_ExcCode(D_ExcCode_new),
		.D_bd(D_bd),
		.E_instr(E_instr),
		.E_pc(E_pc),
		.E_rs_data(E_rs_data),
		.E_rt_data(E_rt_data),
		.E_imm32(E_imm32),
		.E_ExcCode(E_ExcCode),
		.E_bd(E_bd)
		);
		
	// E_ctrl
	wire E_ALUSrc, E_jal;
	wire [3:0] E_ALUOp;
	
	wire E_cal_ov, E_load, E_store;
	
	// ALU
	wire [31:0] E_A, E_B;
	wire E_overflow;
	
	assign E_wdata = E_jal ? E_pc + 8 : 0;
	
	// E_MDU
	wire E_HLSrc, E_A3Src;
	wire [2:0] E_MDUOp;
	wire [31:0] E_HI, E_LO, E_MO;
	
	assign E_MO = (E_HLSrc) ? E_HI : E_LO;
	
	CTRL E_ctrl(
		.instr(E_instr),
		.ALUSrc(E_ALUSrc),
		.ALUOp(E_ALUOp),
		.RegWrite(E_regwrite),
		.GRF_wreg(E_wreg),
		.rs(E_rs_addr),
		.rt(E_rt_addr),
		.E_T_new(E_T_new),
		.Jal(E_jal),
		.Start(E_Start),
		.HLSrc(E_HLSrc),
		.MDUOp(E_MDUOp),
		.A3Src(E_A3Src),
		.cal_ov(E_cal_ov),
		.load(E_load),
		.store(E_store),
		.BD(E_BD)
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
		.res(E_AO),
		.overflow(E_overflow)
		);
		
	MDU E_mdu(
		.clk(clk),
		.reset(reset),
		.MDUOp(E_MDUOp),
		.A1(E_fwd_rs_data),
		.A2(E_fwd_rt_data),
		.Start(E_Start),
		.req(req),
		.Busy(E_Busy),
		.LO(E_LO),
		.HI(E_HI)
		);
		
	assign E_A3 = (E_A3Src) ? E_MO : E_AO;
	
	assign E_ExcCode_new = 
		(|E_ExcCode) ? E_ExcCode :
		(E_overflow) ? ((E_cal_ov) ? `ExcOv :
							 (E_load) ? `ExcAdEL :
							 (E_store) ? `ExcAdES :
							 `ExcNone) :
		`ExcNone;
	
	EM_REG EM_reg(
		.clk(clk),
		.reset(reset),
		.req(req),
		.E_instr(E_instr),
		.E_pc(E_pc),
		.E_A3(E_A3),
		.E_imm32(E_imm32),
		.E_rt_data(E_fwd_rt_data),
		.E_ExcCode(E_ExcCode_new),
		.E_bd(E_bd),
		.M_instr(M_instr),
		.M_pc(M_pc),
		.M_A3(M_A3),
		.M_imm32(M_imm32),
		.M_rt_data(M_rt_data),
		.M_ExcCode(M_ExcCode),
		.M_bd(M_bd)
		);
		
	// DM
	wire M_memwrite, M_Jal, M_load, M_store, M_wd;
	wire M_syscall, M_adel, M_ades;
	wire [1:0] M_MemOp;
	wire [2:0] M_BEOp;
	wire [3:0] M_byteen;
	wire [31:0] M_memaddr, M_memdata;
	
	wire M_WE_cp0;
	wire [4:0] M_rd_addr;
	wire [5:0] M_op;
	
	assign M_memaddr = M_A3,
			 M_memdata = M_fwd_rt_data;
			 
	CTRL M_ctrl(
		.instr(M_instr),
		.MemWrite(M_memwrite),
		.RegWrite(M_regwrite),
		.GRF_wreg(M_wreg),
		.rt(M_rt_addr),
		.M_T_new(M_T_new),
		.Jal(M_jal),
		.MemOp(M_MemOp),
		.BEOp(M_BEOp),
		.load(M_load),
		.store(M_store),
		.syscall(M_syscall),
		.op(M_op),
		.rd(M_rd_addr),
		.WE_CP0(M_WE_cp0),
		.BD(M_BD),
		.eret(M_eret),
		.wd(M_wd)
		);
		
	assign M_fwd_rt_data = 
		(M_rt_addr == 0) ? 0 :
		(M_rt_addr == W_wreg && W_regwrite == 1 && W_T_new == 0) ? W_wdata :
		M_rt_data;
		
	assign M_wdata = M_jal ? M_pc + 8 : M_A3;
	
	wire [31:0] M_data_wdata;
	
	Memory M_mem(
		.memAddr(M_memaddr),
		.MemOp(M_MemOp),
		.memData(M_memdata),
		.memWdata(M_data_wdata),
		.byteen(M_byteen)
		);
	
	BE M_be(
		.A(M_memaddr[1:0]),
		.Din(m_data_rdata),
		.BEOp(M_BEOp),
		.Dout(M_rdata)
		);
	
	wire we_wd = (M_store & M_MemOp == `Memword);
	
	reg swed;
	always @ (posedge clk) begin
		if(reset) 
			swed <= 0;
		else 
			swed <= we_wd ? 1 : swed;
	end
	
	wire [31:0] Up, Low;
	
	wire M_wd_en = M_wd & swed & (Low <= addr_wd) & (addr_wd < Up);
	
	wire M_addr_tc = (M_memaddr >= `addr_tc0_low && M_memaddr <= `addr_tc0_high) | 
						  (M_memaddr >= `addr_tc1_low && M_memaddr <= `addr_tc1_high);
	wire M_addr_int = (M_memaddr >= `addr_int_low && M_memaddr <= `addr_int_high);
	wire M_addr_exc = !((M_memaddr >= `addr_data_low && M_memaddr <= `addr_data_high) |
							  (M_memaddr >= `addr_tc0_low && M_memaddr <= `addr_tc0_high) |
							  (M_memaddr >= `addr_tc1_low && M_memaddr <= `addr_tc1_high) |
							  (M_memaddr >= `addr_int_low && M_memaddr <= `addr_int_high)
							  );
	
	assign M_adel = 
		(M_op == `op_lw && M_memaddr[1:0] != 2'b00) | 
		(M_op == `op_lh && M_memaddr[0] != 1'b0) | 
		((M_op == `op_lh || M_op == `op_lb) && (M_addr_tc)) | 
		(M_load && M_addr_exc); 
	
	assign M_ades = 
		(M_op == `op_sw && M_memaddr[1:0] != 2'b00) |
		(M_op == `op_sh && M_memaddr[0] != 1'b0) |
		((M_op == `op_sh || M_op == `op_sb) && (M_addr_tc)) | 
		(M_store && ((M_memaddr >= 32'h00007f08 && M_memaddr <= 32'h00007f0b) || (M_memaddr >= 32'h00007f18 && M_memaddr <= 32'h00007f1b))) | 
		(M_store && M_addr_exc) |
		(M_wd && swed && !((Low <= addr_wd) && (addr_wd < Up)));
	
	assign M_ExcCode_new = 
		(|M_ExcCode) ? M_ExcCode :
		(M_syscall) ? `ExcSyscall :
		(M_adel) ? `ExcAdEL :
		(M_ades) ? `ExcAdES :
		`ExcNone;
	
	wire M_exlclr = (M_eret);
		
	CP0 M_cp0(
		.clk(clk),
		.reset(reset),
		.WE(M_WE_cp0),
		.A1(M_rd_addr),
		.A2(M_rd_addr),
		.DIn(M_fwd_rt_data),
		.VPC(M_pc),
		.BDIn(M_bd),
		.ExcCode(M_ExcCode_new),
		.HWInt(HWInt),
		.EXLClr(M_exlclr),
		.DOut(M_data_cp0),
		.EPCOut(epc),
		.IntReq(IntReq),
		.Req(req),
		
		.we_wd(we_wd),
		.addr_sw(M_memaddr),
		.value_sw(m_data_rdata),
		.addr_wd(addr_wd),
		.value_wd(value_wd),
		.Up(Up),
		.Low(Low)
	);
		
	MW_REG MW_reg(
		.clk(clk),
		.reset(reset),
		.req(req),
		.M_instr(M_instr),
		.M_pc(M_pc),
		.M_A3(M_A3),
		.M_rdata(M_rdata),
		.M_data_cp0(M_data_cp0),
		.W_instr(W_instr),
		.W_pc(W_pc),
		.W_A3(W_A3),
		.W_rdata(W_rdata),
		.W_data_cp0(W_data_cp0)
		);
		
	// W_ctrl
	wire W_regdst, W_jal;
	wire [1:0] W_MemtoReg;
	wire [4:0] W_rt_addr, W_rd_addr;
	
	// D_GRF
	assign W_wdata = W_jal ? W_pc + 8 :
						  (W_MemtoReg == 2'b00) ? W_A3 :
						  (W_MemtoReg == 2'b01) ? W_rdata :
						  W_data_cp0;
	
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
		.BD(W_BD)
		);
		
endmodule
