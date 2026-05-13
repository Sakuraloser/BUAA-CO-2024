`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:14:01 11/15/2024 
// Design Name: 
// Module Name:    BE 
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
module BE(
	input [1:0] A,
	input [31:0] Din,
	input [2:0] BEOp,
	output reg [31:0] Dout
   );
	
	wire [7:0] Wbyte;
	wire [15:0] Whalf;
	
	assign Wbyte = (A == `byte0) ? Din[7:0] :
						(A == `byte1) ? Din[15:8] :
						(A == `byte2) ? Din[23:16] :
						Din[31:24];
	assign Whalf = (A == `half0) ? Din[15:0] : Din[31:16];					
	
	always @ * begin
		case(BEOp)
			`BEnone: begin
				Dout = Din;
			end
			`BEbyte_unsigned: begin
				Dout = {24'b0, Wbyte};
			end
			`BEbyte_signed: begin
				Dout = {{24{Wbyte[7]}}, Wbyte};
			end
			`BEhalf_unsigned: begin
				Dout = {16'b0, Whalf};
			end
			default: begin
				Dout = {{16{Whalf[15]}}, Whalf};
			end
		endcase
	end

endmodule
