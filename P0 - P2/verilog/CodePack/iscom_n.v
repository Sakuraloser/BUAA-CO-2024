`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   00:43:00 09/05/2024
// Design Name:   idcom
// Module Name:   /media/shared/ComputerConposition/verilog/test/iscom_n.v
// Project Name:  test
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: idcom
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module iscom_n;

	// Inputs
	reg [7:0] ch;

	// Outputs
	wire out;

	// Instantiate the Unit Under Test (UUT)
	idcom uut (
		.ch(ch), 
		.out(out)
	);

	initial begin
		// Initialize Inputs
		ch = 0;

		// Wait 100 ns for global reset to finish
		#100;
		ch = "2";
        
		// Add stimulus here

	end
      
endmodule

