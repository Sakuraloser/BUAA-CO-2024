`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:53:02 10/04/2024 
// Design Name: 
// Module Name:    ext 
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
module ext(
    input [15:0] imm,
    input [1:0] EOp,
    output [31:0] ext
    );
	 
	 // use {} to extend
	 assign ext = (EOp == 2'b00) ? {{16{imm[15]}}, imm} :  // minus buma high is all 1
					  (EOp == 2'b01) ? {16'b0, imm} :
					  (EOp == 2'b10) ? {imm, 16'b0} :
					  {{16{imm[15]}}, imm} << 2;

endmodule
