`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:41:51 11/26/2024 
// Design Name: 
// Module Name:    CP0 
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
`define im SR[15:10]
`define exl SR[1]
`define ie SR[0]
`define bd Cause[31]
`define hwint_pend Cause[15:10]
`define exccode Cause[6:2] 
module CP0(
	input clk,
	input reset,
	input WE,
	input [4:0] A1, 
	input [4:0] A2, 
	input [31:0] DIn,
	input [31:0] VPC,
	input BDIn,
	input [4:0] ExcCode,
	input [5:0] HWInt,
	input EXLClr,
	output [31:0] DOut,
	output [31:0] EPCOut,
	output IntReq,
	output Req,
	
	input we_wd,
	input [31:0] addr_sw,
	input [31:0] value_sw,
	output [31:0] addr_wd,
	output [31:0] value_wd,
	output reg [31:0] Up,
	output reg [31:0] Low
);
	reg [31:0] SR, Cause, EPC, PRID, Addr, Value;
	
	wire ExcReq = (|ExcCode) & !`exl; 				  
	assign IntReq = (|(HWInt & `im)) & `ie & !`exl; 
	assign Req = ExcReq | IntReq; 
	
	wire [31:0] tmp_EPC = (Req) ? ((BDIn) ? (VPC - 32'd4) : VPC) :
								 EPC;
						
	always @ (posedge clk) begin
		if (reset) begin
			SR <= 0;
			Cause <= 0;
			EPC <= 0;
			PRID <= 0;
			Up <= 0;
			Low <= 0;
			Addr <= 0;
			Value <= 0;
		end
		else begin
			if (Req) begin
				`exl <= 1;
				
				`exccode <= (IntReq) ? `ExcInt : ExcCode;
				`bd <= BDIn;
				
				EPC <= tmp_EPC;
			end
			else if (WE) begin
				if(A2 == `CP0sr)
					SR <= DIn;
				else if(A2 == `CP0epc)
					EPC <= DIn;
				else if (A2 == 5'd18) 
					Up <= DIn;
				else if (A2 == 5'd19) 
					Low <= DIn;
			end
			else if (we_wd) begin
				Addr <= addr_sw;
				Value <= value_sw;
			end
			if(EXLClr) `exl <= 0;
			`hwint_pend <= HWInt;
		end
	end
	
	// Êä³ö
	assign DOut = (A1 == `CP0sr) ? SR :
					  (A1 == `CP0cause) ? Cause :
					  (A1 == `CP0epc) ? EPC :
					  (A1 == `CP0prid) ? PRID :
					  (A1 == 5'd18) ? Up :
					  (A1 == 5'd19) ? Low :
					  (A1 == 5'd20) ? Addr :
					  (A1 == 5'd21) ? Value :
					  0;
	
	assign EPCOut = tmp_EPC;
	
	assign addr_wd = Addr;
	assign value_wd = Value;
endmodule
