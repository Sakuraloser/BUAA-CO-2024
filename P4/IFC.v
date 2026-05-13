`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:41:57 10/29/2024 
// Design Name: 
// Module Name:    IFC 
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
module IFC(
	 input reset,
	 input [31:0] pc,
	 output [5:0] op,
	 output [4:0] rs,
	 output [4:0] rt,
	 output [4:0] rd,
	 output [5:0] func,
	 output [15:0] imm16,
	 output [25:0] imm26
    );

	 reg [31:0] rom[0:20000];
	 
	 wire [31:0] addr;
	 assign addr = (pc - 32'h3000) >> 2;
	 
	 always @ * begin
		if (reset) begin
			$readmemh("code.txt", rom);
		end
	 end

	 wire [31:0] instr;
	 assign instr = rom[addr];
	 
	 assign op = instr[31:26],
			  rs = instr[25:21],
			  rt = instr[20:16],
			  rd = instr[15:11],
			  func = instr[5:0],
			  imm16 = instr[15:0],
			  imm26 = instr[25:0];
	
endmodule
