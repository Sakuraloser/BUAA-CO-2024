`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   10:31:34 09/04/2024
// Design Name:   id_fsm
// Module Name:   /media/shared/ComputerConposition/verilog/test/id_n.v
// Project Name:  test
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: id_fsm
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module id_n;

	// Inputs
	reg [8:0] char;
	reg clk;

	// Outputs
	wire out;

	// Instantiate the Unit Under Test (UUT)
	id_fsm uut (
		.char(char), 
		.clk(clk), 
		.out(out)
	);

	initial begin
		// Initialize Inputs
		char = 0;
		clk = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		char=8'd97;
		#100 char=8'd98;
		#100 char=8'd99;
		#100 char=8'd100;
		#100 char=8'd49;
		#100 char=8'd50;
		#100 char=8'd51;
		#100 char=8'd52;
		#100 char=8'd21;

	end
      
endmodule

