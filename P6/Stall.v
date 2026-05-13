`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:58:36 11/07/2024 
// Design Name: 
// Module Name:    Stall 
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
module Stall(
	 input [31:0] D_instr,
	 input [31:0] E_instr,
	 input [31:0] M_instr,
	 input [31:0] W_instr,
	 input Start,
	 input Busy,
	 output stall
    );
	 
	 wire [4:0] D_rs_addr, D_rt_addr;
	 wire [4:0] E_wreg_addr, M_wreg_addr;
	 
	 wire [1:0] D_T_use_rs, D_T_use_rt;
	 wire [1:0] E_T_new, M_T_new;
	 
	 wire E_WE, W_WE;
	 
	 wire D_mdu;
	 
	 CTRL ctrl_stall_D(
		.instr(D_instr),
		.rs(D_rs_addr),
		.rt(D_rt_addr),
		.D_T_use_rt(D_T_use_rt),
		.D_T_use_rs(D_T_use_rs),
		.mdu(D_mdu)
		);
	 CTRL ctrl_stall_E(
		.instr(E_instr),
		.GRF_wreg(E_wreg_addr),
		.E_T_new(E_T_new),
		.RegWrite(E_WE),
		.Sign3(E_sign3)
		);
	 CTRL ctrl_stall_M(
		.instr(M_instr),
		.GRF_wreg(M_wreg_addr),
		.M_T_new(M_T_new),
		.RegWrite(W_WE),
		.Sign3(M_sign3)
		);
	 
	 wire E_stall_rs = ((E_sign3) ? (D_rs_addr == 5'd5 || D_rs_addr == 5'd4) : (D_rs_addr == E_wreg_addr)) & (D_rs_addr !=0 ) & (D_T_use_rs < E_T_new) & E_WE;
	 wire E_stall_rt = ((E_sign3) ? (D_rt_addr == 5'd5 || D_rt_addr == 5'd4) : (D_rt_addr == E_wreg_addr)) &(D_rt_addr !=0 ) & (D_T_use_rt < E_T_new) & E_WE;
	 wire M_stall_rs = ((M_sign3) ? (D_rs_addr == 5'd5 || D_rs_addr == 5'd4) : (D_rs_addr == M_wreg_addr)) & (D_rs_addr !=0 ) & (D_T_use_rs < M_T_new) & W_WE;
	 wire M_stall_rt = ((M_sign3) ? (D_rs_addr == 5'd5 || D_rs_addr == 5'd4) : (D_rs_addr == M_wreg_addr)) & (D_rt_addr !=0 ) & (D_T_use_rt < M_T_new) & W_WE;
	 wire E_stall_mdu = (Start | Busy) & (D_mdu);
	 
	 assign stall = E_stall_rs | E_stall_rt | M_stall_rs | M_stall_rt | E_stall_mdu;
	 
endmodule
