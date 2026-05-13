`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   14:36:00 10/04/2024
// Design Name:   alu
// Module Name:   E:/ComputerComposition/verilog/test/alu_test.v
// Project Name:  code
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: alu
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module alu_test;

	// Inputs
	reg [31:0] A;
	reg [31:0] B;
	reg [2:0] ALUOp;

	// Outputs
	wire [31:0] C;

	// Instantiate the Unit Under Test (UUT)
	alu uut (
		.A(A), 
		.B(B), 
		.ALUOp(ALUOp), 
		.C(C)
	);

	initial begin
		// Initialize Inputs
		A = 0;
		B = 0;
		ALUOp = 0;

		// Wait 100 ns for global reset to finish
		#100;
		A = 1;
		B = 1;
		ALUOp = 0;
		#100
		ALUOp = 3'b001;
		#100
		ALUOp = 3'b010;
		#100
		ALUOp = 3'b011;
		#100
		ALUOp = 3'b100;
		#100
		ALUOp = 3'b101;
        
		// Add stimulus here

	end
      
endmodule

