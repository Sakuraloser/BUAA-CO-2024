`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:22:23 10/29/2024 
// Design Name: 
// Module Name:    DM 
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
module DM(
	 input clk,
    input reset,
    input memWrite,
	 input [31:0] pc,
    input [31:0] memAddr,
    input [31:0] memData,
    output [31:0] rData
    );
	 
	 reg [31:0] mem[0:3071];
	 integer i;
	 
	 wire [11:0] addr;
	 assign addr = memAddr[13:2];
	 assign rData = mem[addr];
	 
	 always @ (posedge clk) begin
		if (reset) begin
			for (i = 0; i < 3072; i = i + 1) begin
				mem[i] <= 32'b0;
			end
		end
		else begin
			if (memWrite) begin
				mem[addr] <= memData;
			end
			else begin
				mem[addr] <= mem[addr];
			end
		end
	 end

	 
	 
	 
endmodule
