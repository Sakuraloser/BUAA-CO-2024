`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:09:56 09/04/2024 
// Design Name: 
// Module Name:    id_fsm 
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
`define 0 8'd48
`define 9 8'd57
`define A 8'd65
`define Z 8'd90
`define a 8'd97
`define z 8'd122
`define ch 2'b00
`define alpha 2'b01
`define num 2'b10
`define right 2'b11
module id_fsm(
    input [7:0] char,
    input clk,
    output out
    );
	reg [1 : 0] status = `ch;
	assign out = status == `right ? 1 : 0; 
	always@(posedge clk) begin
		case (status) 
			`ch: begin
				if ((`a <= char && char <=`z) || (`A <= char && char <=`Z)) begin
					status <= `alpha;
				end
				else if (`0 <= char && char <= `9) begin 
					status <= `num;
				end
				else begin
					status <= `ch;
				end
			end
			`alpha: begin
				if ((`a <= char && char <=`z) || (`A <= char && char <=`Z)) begin
					status <= `alpha;
				end
				else if (`0 <= char && char <= `9) begin 
					status <= `right;
				end
				else begin
					status <= `ch;
				end
			end
			`num: begin
				if ((`a <= char && char <=`z) || (`A <= char && char <=`Z)) begin
					status <= `alpha;
				end
				else if (`0 <= char && char <= `9) begin 
					status <= `num;
				end
				else begin
					status <= `ch;
				end
			end
			`right:begin
				if ((`a <= char && char <=`z) || (`A <= char && char <=`Z)) begin
					status <= `alpha;
				end
				else if (`0 <= char && char <= `9) begin 
					status <= `right;
				end
				else begin
					status <= `ch;
				end
			end
			default: status <= status;
		endcase
	end

endmodule
