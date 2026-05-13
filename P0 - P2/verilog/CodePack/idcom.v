`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:41:57 09/05/2024 
// Design Name: 
// Module Name:    idcom 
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
module idcom(
    input [7:0] ch,
    output reg out
    );
	case (ch)
		"^" : begin
			out <= 1;
		end
endmodule
