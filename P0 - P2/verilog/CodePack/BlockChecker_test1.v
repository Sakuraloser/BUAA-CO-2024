`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:04:00 10/04/2024
// Design Name:   BlockChecker
// Module Name:   E:/ComputerComposition/verilog/test/BlockChecker_test1.v
// Project Name:  code
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: BlockChecker
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module BlockChecker_test1;

	// Inputs
	reg clk;
	reg reset;
	reg [7:0] in;

	// Outputs
	wire result;
	wire [3:0] status;

	// Instantiate the Unit Under Test (UUT)
	BlockChecker uut (
		.clk(clk), 
		.reset(reset), 
		.in(in), 
		.result(result), 
		.status(status)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		reset = 1;
		in = 0;

		// Wait 100 ns for global reset to finish
		#100;
      reset = 0;
		in = "a";
		#2
		in = " ";
		#2
		in = "B";
		#2
		in = "E";
		#2
		in = "g";
		#2
		in = "I";
		#2
		in = "n";
		#2
		in = " ";
		#2
		in = "E";
		#2
		in = "n";
		#2
		in = "d";
		#2
		in = "c";
		#2
		in = " ";
		#2
		in = "e";
		#2
		in = "n";
		#2
		in = "d";
		#2
		in = " ";
		#2
		in = "e";
		#2
		in = "n";
		#2
		in = "d";
		#2
		in = " ";
		#2
		in = "b";
		#2
		in = "E";
		#2
		in = "G";
		#2
		in = "i";
		#2
		in = "n";  
		// Add stimulus here

	end
   
always #1 clk = ~clk;	
endmodule

