`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:57:45 09/03/2024 
// Design Name: 
// Module Name:    code 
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
module code(
    input Clk,
    input Reset,
    input Slt,
    input En,
    output reg [63:0] Output0,
    output reg [63:0] Output1
    );
	reg [1:0] count1;
	initial begin
		count1 = 2'b00;
		Output0 = 63'b0;
		Output1 = 63'b0;
	end
	always@(posedge Clk) begin
		if(Reset) begin
			Output0 <= 63'b0;
			Output1 <= 63'b0;
			count1 <= 2'b00;
		end
		else if(En) begin 
			if(~Slt) begin
				Output0 <= Output0 + 63'b1;
			end
			else begin 
				if(count1==2'b11) begin
					count1 <= 2'b00;
					Output1 <= Output1 + 63'b1;
				end
				else begin
					count1 <= count1 + 2'b01;
				end
			end
		end
	end

endmodule
