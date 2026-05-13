`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   10:36:56 09/04/2024
// Design Name:   id_fsm
// Module Name:   /media/shared/ComputerConposition/verilog/test/id_fsm_n.v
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

module id_fsm_n;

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
		#100 
        
		// Add stimulus here
		char=8'd97;
		#10 char=8'd98;
		#10 char=8'd99;
		#10 char=8'd100;
		#10 char=8'd49;
		#10 char=8'd50;
		#10 char=8'd51;
		#10 char=8'd52;
		#10 char=8'd21;
		#10 char=8'd50;
		#10 char=8'd101;
		#10 char=8'd54;
		#10 char="f";
		#10 char="9";
		

	end
	always #5 clk=~clk;
      
endmodule

