`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:05:05 10/04/2024 
// Design Name: 
// Module Name:    Blockinecker 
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
module BlockChecker(
    input clk,
    input reset,
    input [7:0] in,
    output result
    );
	 
	 parameter plain = 0,
				  begin_b = 1,
				  begin_e = 2,
				  begin_g = 3,
				  begin_i = 4,
				  begin_n = 5,
				  end_e = 6,
				  end_n = 7,
				  end_d = 8,
				  error = 9;
	 
	 reg [3:0] status;
	 reg signed [31:0] count;
	 
	 assign result = (count == 0) ? 1 : 0;
	 
	 initial begin
		count = 0;
		status = plain;
	 end
	 
	 always@(posedge clk or posedge reset) begin
			if(reset) begin
				status <= plain;
				count <= 0;
			end
			else begin
		
				case (status)
					plain: begin
						if (in == "b" || in == "B") status <= begin_b;
						else if (in == "e" || in == "E") status <= end_e;
						else if (in == " ") status <=plain;
						else status <= error;
					end
					begin_b: begin
						if (in == "e" || in == "E") status <= begin_e;
						else if (in == " ") status <= plain;
						else status <= error;
					end
					begin_e: begin
						if (in == "g" || in == "G") status <= begin_g;
						else if (in == " ") status <= plain;
						else status <= error;
					end
					begin_g: begin
						if (in == "i" || in == "I") status <= begin_i;
						else if (in == " ") status <= plain;
						else status <= error;
					end
					begin_i: begin
						if (in == "n" || in == "N") begin
							if (count >= 0) begin
								count <= count + 1;
							end
							status <= begin_n;
						end
						else if (in == " ") status <= plain;
						else status <= error;
					end
					begin_n: begin
						if (in == " ") begin
							status <= plain;
						end
						else begin
							status <= error;
							count <= count - 1;
						end
					end
					end_e: begin
						if (in == "n" || in == "N") status <= end_n;
						else if (in == " ") status <= plain;
						else status <= error;
					end
					end_n: begin
						if (in == "d" || in == "D") begin
							status <= end_d;
							count <= count - 1;
						end
						else if (in == " ") status <= plain;
						else status <= error;
					end
					end_d: begin
						if (in == " ") begin
							status <= plain;
						end
						else begin
							status <= error;
							count <= count + 1;
						end
					end
					error: begin
						if (in == " ") status <= plain;
						else status <= error;
					end
					default: begin
						status <= error;
					end
				endcase
				
		end
	 end

endmodule
