`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:35:42 10/04/2024 
// Design Name: 
// Module Name:    expr 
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
module expr(
    input clk,
    input clr,
    input [7:0] in,
    output out
    );
	 parameter S0 = 2'b00,
				  S1 = 2'b01,
				  S2 = 2'b10,
				  S3 = 2'b11;
	 reg [1:0] status;
	 
	 assign out = (status == S1) ? 1 : 0;
	 
	 initial begin
		status = S0;
	 end
	 
	 always@(posedge clk or posedge clr) begin
		if (clr) begin
			status <= S0;
		end
		else begin
			case (status) 
				S0: begin
					status <= (in >= "0" && in <= "9") ? S1 : S3;
				end
				S1: begin
					status <= (in >= "0" && in <= "9") ? S3 : S2;
				end
				S2: begin
					status <= (in >= "0" && in <= "9") ? S1 : S3;
				end
				default: begin
					status <= status;
				end
			endcase
		end
	 end
	 
endmodule
