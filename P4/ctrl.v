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
module ctrl(
    input [5:0] op,
	 input [5:0] func,
	 input [4:0] rt,
	 output RegDst,
    output MemtoReg,
    output ALUSrc,
    output MemRead,
    output MemWrite,
    output RegWrite,
    output ExtendType,
	 output Jal,
	 output Byte,
	 output sign1,
	 output sign2,
	 output sign3,
    output [2:0] NPCOp,
	 output [3:0] ALUOp
    );
	 
	 parameter R = 6'b000000,
				  ori = 6'b001101,
				  lui = 6'b001111,
				  lw = 6'b100011,
				  sw = 6'b101011,
				  beq = 6'b000100,
				  jal = 6'b000011,
				  lb = 6'b100000,
				  sb = 6'b101000,
				  cmp = 6'b000001;
				  
	 parameter add = 6'b100000,
				  sub = 6'b100010,
				  jr = 6'b001000,
				  sllv = 6'b000100,
				  jalr = 6'b001001;
	 
	 parameter bgezal = 5'b10001;
	 
	 parameter ALUadd = 4'b0001,
				  ALUsub = 4'b0010,
				  ALUor = 4'b0011,
				  ALUlui = 4'b0100,
				  ALUsign1 = 4'b0101,
				  ALUsign2 = 4'b0110,
				  ALUsign3 = 4'b0111;
				  
	 parameter NPCcommon = 3'b00,
				  NPCbeq = 3'b001,
				  NPCjal = 3'b010,
				  NPCjr = 3'b011,
				  NPCsign1 = 3'b100;
	 
	 assign RegDst = (op == R) ? 1 : 0,
			  MemtoReg = (op == lw || op == lb) ? 1 : 0,
			  ALUSrc = (op == R || op == beq || sign1) ? 0 : 1,
			  MemRead = (op == lw || op == lb) ? 1 : 0,
			  MemWrite = (op == sw || op == sb) ? 1 : 0,
			  RegWrite = ((op == R && func != jr)|| op == ori || op == lui || op == lw || op == lb || op == jal || (op == cmp && rt == bgezal)) ? 1 : 0,
			  ExtendType = (op == ori || op == lui) ? 1 : 0,
			  Jal = (op == jal) ? 1 : 0,
			  Byte = (op == lb || op == sb) ? 1 : 0,
			  sign1 = (op == cmp && rt == bgezal) ? 1 : 0,
			  sign3 = (op == R && func == jalr) ? 1 : 0;
	
	 assign NPCOp = (op == beq) ? NPCbeq :
						 (op == jal) ? NPCjal :
						 (op == R && (func == jr || func == jalr)) ? NPCjr :
						 (op == cmp && rt == bgezal) ? NPCsign1 : 
						 NPCcommon;
	 
	 assign ALUOp = (op == lw || op == sw || op == lb || op == sb || (op == R && func == add)) ? ALUadd :
						 (op == beq || (op == R && func == sub)) ? ALUsub :
						 (op == ori) ? ALUor :
						 (op == lui) ? ALUlui :
						 (op == cmp && rt == bgezal) ? ALUsign1 :
						 (op == R && func == sllv) ? ALUsign2 :
						 0;

endmodule
