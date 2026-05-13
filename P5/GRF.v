`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:02:27 10/29/2024 
// Design Name: 
// Module Name:    GRF 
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
module GRF(
	 input [31:0] pc,
    input [4:0] reg1,
    input [4:0] reg2,
    input [4:0] wreg,
    input reset,
	 input clk,
    input regwrite,
    input [31:0] wdata,
    output [31:0] rdata1,
    output [31:0] rdata2
    );
	 
	 reg [31:0] register[0:31];
	 integer i;
	 
	 always@(posedge clk) begin
		if (reset) begin
			for (i = 0; i < 32; i = i + 1) begin
				register[i] = 0;
			end
		end
		else begin
			if (regwrite) begin
				if (wreg != 0) begin
					register[wreg] <= wdata;
				end
				$display("%d@%h: $%d <= %h", $time, pc, wreg, wdata);
			end
		end
	 end
	 
	 assign rdata1 = (reg1 == 0) ? 0 :
						  (reg1 == wreg && regwrite == 1) ? wdata :
						  register[reg1];
	 assign rdata2 = (reg2 == 0) ? 0 :
						  (reg2 == wreg && regwrite == 1) ? wdata :
						  register[reg2];


endmodule
