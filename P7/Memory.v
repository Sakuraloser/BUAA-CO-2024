`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:59:43 11/15/2024 
// Design Name: 
// Module Name:    Memory 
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
module Memory(
	 input [31:0] memAddr,
	 input [1:0] MemOp,
	 input [31:0] memData,
	 output reg [31:0] memWdata,
	 output reg [3:0] byteen
    );

	 wire [1:0] A = memAddr[1:0];
	 
	 always @ * begin
		case(MemOp)
			`Memword: begin
				byteen = 4'b1111;
				memWdata = memData;
			end
			`Membyte: begin
				if (A == 2'b00) byteen = 4'b0001;
				else if (A == 2'b01) byteen = 4'b0010;
				else if (A == 2'b10) byteen = 4'b0100;
				else byteen = 4'b1000;
				memWdata = {4{memData[7:0]}};
			end
			`Memhalf: begin
				if (A == 2'b00) byteen = 4'b0011;
				else byteen = 4'b1100;
				memWdata = {2{memData[15:0]}};
			end
			default: begin
				byteen = 4'b0000;
				memWdata = 0;
			end
		endcase
	 end

endmodule
