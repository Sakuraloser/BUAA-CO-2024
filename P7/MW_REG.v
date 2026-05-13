`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:22:28 11/06/2024 
// Design Name: 
// Module Name:    MW_REG 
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
module MW_REG(
    input clk,
    input reset,
	 input req,
	 input [31:0] M_instr,
	 input [31:0] M_pc,
	 input [31:0] M_rdata,
	 input [31:0] M_A3,
	 input [31:0] M_data_cp0,
	 output reg[31:0] W_instr,
	 output reg [31:0] W_pc,
	 output reg [31:0] W_rdata,
	 output reg [31:0] W_A3,
	 output reg [31:0] W_data_cp0
    );
	 
	 always @ (posedge clk) begin
		if (reset || req) begin
			W_instr <= 0;
			W_pc <= (req) ? 32'h00004180 : 0;
			W_rdata <= 0;
			W_A3 <= 0;
			W_data_cp0 <= 0;
		end
		else begin	
			W_instr <= M_instr;
			W_pc <= M_pc;
			W_rdata <= M_rdata;
			W_A3 <= M_A3;
			W_data_cp0 <= M_data_cp0;
		end
	 end

endmodule
