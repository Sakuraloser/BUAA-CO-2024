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
	 input [31:0] pc,
    input memRead,
    input memWrite,
    input [31:0] memAddr,
    input [31:0] memData,
	 input Byte,
    output reg [31:0] rData
    );
	 
	 reg [31:0] mem[0:32'hfff - 1];
	 integer i;
	 
	 reg [31:0] rData_temp;
	 wire [11:0] addr;
	 wire [11:0] bytes;
	 
	 assign addr = memAddr[13:2],
			  bytes = memAddr[1:0];
	 
    always @ * begin
		rData_temp = mem[addr];
		if (!Byte) begin
			rData = rData_temp;
		end
		else begin
			case(bytes)
				2'b00:
					rData = {{24{rData_temp[7]}}, rData_temp[7 : 0]};
				2'b01:
					rData = {{24{rData_temp[15]}}, rData_temp[15 : 8]};
				2'b10:
					rData = {{24{rData_temp[23]}}, rData_temp[23 : 16]};
				2'b11:
					rData = {{24{rData_temp[31]}}, rData_temp[31 : 24]};
			endcase
		end
	 end
	 
	 reg [31:0] fixed_data;
	 always @ * begin
		if (!Byte) begin
			fixed_data <= memData;
		end
		else begin
			case(bytes) 
				2'b00: 
					fixed_data <= {rData_temp[31:8], memData[7:0]};
				2'b01:
					fixed_data <= {rData_temp[31:16], memData[7:0], rData_temp[7:0]};
				2'b10:
					fixed_data <= {rData_temp[31:24], memData[7:0], rData_temp[15:0]};
				2'b11:
					fixed_data <= {memData[7:0], rData_temp[23:0]};
			endcase
		end
	 end
	 
	 always @ (posedge clk) begin
		if (reset) begin
			for (i = 0; i < 32'hfff; i = i + 1) begin
				mem[i] <= 32'b0;
			end
		end
		else begin
			if (memWrite) begin
				mem[addr] <= fixed_data;
				$display("@%h: *%h <= %h", pc, {memAddr[31:2], 2'b00}, fixed_data);
			end
			else begin
				mem[addr] <= mem[addr];
			end
		end
	 end

	 
	 
	 
endmodule
