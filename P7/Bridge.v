`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:55:18 11/23/2024 
// Design Name: 
// Module Name:    Bridge 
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
module Bridge(
	output [31:0] m_data_addr,
	output [31:0] m_data_wdata,
	output [3:0] m_data_byteen,
	input [31:0] m_data_rdata,
	
	input [31:0] tmp_m_data_addr,
	input [31:0] tmp_m_data_wdata,
	input [3:0] tmp_m_data_byteen,
	output [31:0] tmp_m_data_rdata,
	
	output [31:2] TC0_Addr,
	output TC0_WE,
	output [31:0] TC0_Din,
	input [31:0] TC0_Dout,
	
	output [31:2] TC1_Addr,
	output TC1_WE,
	output [31:0] TC1_Din,
	input [31:0] TC1_Dout,
	
	output [31:0] m_int_addr,
	output [3:0] m_int_byteen
);

	wire hit_DM = (tmp_m_data_addr >= `addr_data_low && tmp_m_data_addr <= `addr_data_high);
	wire hit_TC0 = (tmp_m_data_addr >= `addr_tc0_low && tmp_m_data_addr <= `addr_tc0_high);
	wire hit_TC1 = (tmp_m_data_addr >= `addr_tc1_low && tmp_m_data_addr <= `addr_tc1_high);
	wire hit_int = (tmp_m_data_addr >= `addr_int_low && tmp_m_data_addr <= `addr_int_high);
	
	assign 
		m_data_byteen = (hit_DM) ? tmp_m_data_byteen : 4'b0000,
		m_data_addr = tmp_m_data_addr,
		m_data_wdata = tmp_m_data_wdata;
	
	assign 
		TC0_WE = hit_TC0 & (&tmp_m_data_byteen),
		TC0_Addr = tmp_m_data_addr[31:2],
		TC0_Din = tmp_m_data_wdata;
		
	assign 
		TC1_WE = hit_TC1 & (&tmp_m_data_byteen),
		TC1_Addr = tmp_m_data_addr[31:2],
		TC1_Din = tmp_m_data_wdata;
	
	assign
		m_int_addr = (hit_int && (|tmp_m_data_byteen)) ? tmp_m_data_addr : 32'h0,
		m_int_byteen = (hit_int && (|tmp_m_data_byteen)) ? tmp_m_data_byteen : 4'b0;
	
	assign tmp_m_data_rdata = (hit_TC0) ? TC0_Dout :
									  (hit_TC1) ? TC1_Dout :
									  m_data_rdata;
endmodule
