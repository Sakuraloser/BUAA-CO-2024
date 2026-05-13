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
module mips(
    input clk,
    input reset
    );

	// IFC
	wire [4:0] rs, rt, rd;
	wire [5:0] op, func;
	wire [15:0] imm16;
	wire [25:0] imm26;
	reg [31:0] pc; 

	// EXT
	wire [31:0] zeroext, signext;

	// ctrl
	wire 
		RegDst, 
		MemtoReg, 
		ALUSrc, 
		MemRead, 
		MemWrite, 
		RegWrite, 
		ExtendType, 
		Jal, 
		Byte,
		sign1,
		sign2,
		sign3;
	wire [2:0] NPCOp;
	wire [3:0] ALUOp; 

	// GRF
	wire [4:0] wreg;
	wire [31:0] RegData;
	wire [31:0] rdata1, rdata2;

	assign wreg = (Jal || sign1) ? 5'd31 :
					(RegDst == 0) ? rt :
					rd;
	
	// ALU
	wire [31:0] A, B, res;
	wire zero;
	
	assign A = rdata1;
	assign B = ALUSrc == 0 ? rdata2 :
				  ExtendType ? zeroext :
				  signext;
				  
	// DM
	wire [31:0] rData;
	
	assign RegData = (Jal || sign1 || sign3) ? pc + 4 :
						  MemtoReg == 0 ? res :
						  rData;
						  
	// NPC
	wire [31:0] npc;
	wire [31:0] gprRs;
	
	assign gprRs = (sign3 && wreg == rs) ? RegData : rdata1;

		always@(posedge clk) begin
			if (reset) begin
				pc <= 32'h00003000;
			end
			else begin
				pc <= npc;
			end
		end
	
		IFC ifc(.reset(reset),
				  .pc(pc),
				  .op(op), 
				  .rs(rs), 
				  .rt(rt), 
				  .rd(rd), 
				  .imm16(imm16), 
				  .imm26(imm26),
				  .func(func)
				  );
		EXT ext(.imm16(imm16),
				  .zeroext(zeroext), 
				  .signext(signext)
				  );
		ctrl ctrl1(.op(op), 
					  .func(func),
					  .rt(rt),
					  .RegDst(RegDst), 
					  .MemtoReg(MemtoReg), 
					  .ALUSrc(ALUSrc), 
					  .MemRead(MemRead), 
					  .MemWrite(MemWrite), 
					  .RegWrite(RegWrite), 
					  .ExtendType(ExtendType), 
					  .Jal(Jal), 
					  .Byte(Byte),					  
					  .NPCOp(NPCOp),
					  .ALUOp(ALUOp),
					  .sign1(sign1),
					  .sign2(sign2),
					  .sign3(sign3)
					  );
		GRF grf2(.pc(pc),
				  .reg1(rs), 
				  .reg2(rt), 
				  .wreg(wreg), 
				  .reset(reset), 
				  .clk(clk), 
				  .regwrite(RegWrite), 
				  .wdata(RegData), 
				  .rdata1(rdata1), 
				  .rdata2(rdata2)
				  );
		ALU alu(.ALUOp(ALUOp),
				  .A(A), 
				  .B(B),
				  .zero(zero),
				  .res(res)
				  );
		DM dm2(.pc(pc),
				 .reset(reset), 
				 .clk(clk), 
				 .Byte(Byte),
				 .memRead(MemRead), 
				 .memWrite(MemWrite), 
				 .memAddr(res), 
				 .memData(rdata2), 
				 .rData(rData)
				 );
		NPC npc1(.pc(pc), 
				  .imm26(imm26), 
				  .imm32(signext), 
				  .gprRs(gprRs),
				  .NPCOp(NPCOp), 
				  .zero(zero),
				  .npc(npc)
				  );

endmodule
