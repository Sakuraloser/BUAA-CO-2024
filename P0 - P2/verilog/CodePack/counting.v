`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:26:17 09/03/2024 
// Design Name: 
// Module Name:    counting 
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
module counting(
    input [1:0] num,
    input clk,
    output reg ans
    );
	reg [1:0] status;
	
	initial begin
		ans <= 0;
		status <=2'b00;
	end
	
	always@(posedge clk) begin
		case (status)
			2'b00: begin
				if(num==2'b01) begin
					status <= 2'b01;
				end
				else begin
					status <= 2'b00;
				end
			end
			2'b01: begin
				if(num==2'b10) begin
					status <= 2'b10;
				end
				else if (num==2'b01) begin
					status <= 2'b01;
				end
				else begin
					status <= 2'b00;
				end
			end
			2'b10: begin
				if (num==2'b01) begin
					status <= 2'b01;
				end
				else if(num==2'b10) begin
					status <= 2'b10;
				end
				else if(num==2'b11) begin
					ans <= 1;
					status <= 2'b11;
				end
			end
				2'b11: begin
					ans <= 0;
					if(num==2'b01) begin
						status <= 2'b01;
					end
					else if(num==2'b10) begin 
						status <= 2'b00;
					end
					else if(num==2'b11) begin 
						ans <= 1;
						status <=2'b11;
					end
				end
		endcase
	end
	
endmodule
