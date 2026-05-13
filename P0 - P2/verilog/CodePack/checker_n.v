`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   12:23:16 09/05/2024
// Design Name:   cpu_checker
// Module Name:   /media/shared/ComputerConposition/verilog/test/checker_n.v
// Project Name:  test
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: cpu_checker
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module checker_n;

	// Inputs
	reg clk;
	reg reset;
	reg [7:0] char;

	// Outputs
	wire [2:0] status;
	wire [1:0] format_type;

	// Instantiate the Unit Under Test (UUT)
	cpu_checker uut (
		.clk(clk), 
		.reset(reset), 
		.char(char), 
		.format_type(format_type)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		reset = 1;
		char = 0;

		// Wait 100 ns for global reset to finish
		#10 reset = 0;
		
      //^ 1 0 2 4 @ 0 0 0 0 3 0 f c : $ 2 < = 8 9 a b c d e f # ^ 6 4  
		// Add stimulus here
		#2 char = "^";
		#2 char = "1";
		#2 char = "0";
		#2 char = "2";
		#2 char = "4";
		#2 char = "@";
		#2 char = "0";
		#2 char = "0";
		#2 char = "0";
		#2 char = "0";
		#2 char = "3";
		#2 char = "0";
		#2 char = "f";
		#2 char = "c";
		#2 char = ":";
		#2 char = "$";
		#2 char = "8";
		#2 char = "0";
		#2 char = "0";
		#2 char = "0";
		#2 char = "<";
		#2 char = "=";
		#2 char = "8";
		#2 char = "9";
		#2 char = "a";
		#2 char = "b";
		#2 char = "c";
		#2 char = "d";
		#2 char = "e";
		#2 char = "f";
		#2 char = "#";
		#2 char = "^";

	end
   always #1 clk = ~clk;
endmodule

