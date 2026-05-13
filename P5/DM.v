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
	 input Byteen, 
    output reg [31:0] rData
    );
	 
	 reg [31:0] mem[0:3071];
	 integer i;
	 
	 wire [1:0] bytes;
	 wire [11:0] addr;
	 wire [31:0] mem_data;
	 
	 assign bytes = memAddr[1:0];
	 assign addr = memAddr[13:2];
	 assign mem_data = mem[addr];
	 
	 reg [31:0] mem_wdata;
	 
	 always @ * begin
		// 对输出数据处理
		if (!Byteen) begin
			rData = mem_data;
		end
		else begin
			case(bytes) 
				2'b00: begin
					rData = {{24{mem_data[7]}}, mem_data[7:0]};
				end
				2'b01: begin
					rData = {{24{mem_data[15]}}, mem_data[15:8]};
				end
				2'b10: begin
					rData = {{24{mem_data[24]}}, mem_data[23:16]};
				end
				default: begin
					rData = {{24{mem_data[31]}}, mem_data[31:24]};
				end
			endcase
		end
		
		// 对写入数据处理
		if (!Byteen) begin
			mem_wdata = memData;
		end
		else begin
			case(bytes) 
				2'b00: begin
					mem_wdata = {mem_data[31:8], memData[7:0]};
				end
				2'b01: begin
					mem_wdata = {mem_data[31:16], memData[7:0], mem_data[7:0]};
				end
				2'b10: begin
					mem_wdata = {mem_data[31:24], memData[7:0], mem_data[15:0]};
				end
				default: begin
					mem_wdata = {memData[7:0], mem_data[23:0]};
				end
			endcase
		end
	 end
	 
	 always @ (posedge clk) begin
		if (reset) begin
			for (i = 0; i < 3072; i = i + 1) begin
				mem[i] <= 32'b0;
			end
		end
		else begin
			if (memWrite) begin
				mem[addr] <= mem_wdata;
				$display("%d@%h: *%h <= %h", $time, pc, {memAddr[31:2], 2'b00}, mem_wdata);
			end
			else begin
				mem[addr] <= mem[addr];
			end
		end
	 end

	 
	 
	 
endmodule
