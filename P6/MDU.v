`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:22:40 11/18/2024 
// Design Name: 
// Module Name:    MDU 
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
module MDU(
	input clk,
	input reset,
	input [31:0] A1, 
	input [31:0] A2,
	input [2:0] MDUOp,
	input Start,
	output reg Busy,
	output reg [31:0] LO,
	output reg [31:0] HI
   );
	 
	reg [31:0] cycle_cnt;
	reg [31:0] LO_temp, HI_temp;
	wire mult, div, md;
	assign mult = (MDUOp == `MDUmult | 
					   MDUOp == `MDUmultu
					   );
	assign div = (MDUOp == `MDUdiv | 
					  MDUOp == `MDUdivu | 
					  MDUOp == `MDUsign1
					 );
	assign md = (mult | div);
	assign mh = (MDUOp == `MDUmtlo | MDUOp == `MDUmthi);
	
	reg [31:0] HI_sign1, LO_sign1;
	always @ * begin
		if (A1 >= A2) begin
			LO_sign1 = {1'b0, A1} / {1'b0, A2};
			HI_sign1 = {1'b0, A1} % {1'b0, A2};
		end
		else begin
			LO_sign1 = {1'b0, A2} / {1'b0, A1};
			HI_sign1 = {1'b0, A2} % {1'b0, A1};
		end
	end
	
	always @ (posedge clk) begin
		if(reset) begin
			cycle_cnt <= 0;
			HI <= 0;
			LO <= 0;
			Busy <= 0;
		end
		else begin
			if(cycle_cnt ==0) begin
				if (Start) begin
					Busy <= 1;
					if (mult) begin
						cycle_cnt <= 5;
					end
					else if (div) begin
						cycle_cnt <= 10;
					end
					else begin
						cycle_cnt <= 1;
					end
					case(MDUOp)
						`MDUmult: begin
							{HI_temp, LO_temp} <= $signed(A1) * $signed(A2);
						end
						`MDUmultu: begin
							{HI_temp, LO_temp} <= {32'b0, A1} * {32'b0, A2};
						end
						`MDUdiv: begin
							LO_temp <= $signed(A1) / $signed(A2);
							HI_temp <= $signed(A1) % $signed(A2);
						end
						`MDUdivu: begin
							LO_temp <= {1'b0, A1} / {1'b0, A2};
							HI_temp <= {1'b0, A1} % {1'b0, A2};
						end
						`MDUsign1: begin
							LO_temp <= LO_sign1;
							HI_temp <= HI_sign1;
						end
					endcase
				end
				else begin
					if (MDUOp == `MDUmtlo) begin
						LO <= A1;
					end
					else if (MDUOp == `MDUmthi) begin
						HI <= A1;
					end
					else begin
						LO <= LO;
						HI <= HI;
					end
				end
			end
			else if (cycle_cnt == 1) begin
				Busy <= 0;
				HI <= HI_temp;
				LO <= LO_temp;
				cycle_cnt <= 0;
			end
			else begin
				cycle_cnt <= cycle_cnt - 1;
			end
		end
	end

endmodule
