`define S0 3'b000 
`define S1 3'b001 
`define S2 3'b010 
`define S3 3'b011 
`define S4 3'b100 
`define S5 3'b101 
`define S6 3'b110 
`define S7 3'b111
module cpu_checker (
    input clk,
    input reset,
    input [7:0] char,
	 input [15:0] freq,
	 output [3:0] error_code,
	 output [1:0] format_type
);

	reg isprime; 
	reg [1:0] type;
   reg [2:0] status;
	reg [3:0] cnt,error;
	reg [31:0] digit;
	integer i;
	
    
	assign format_type = ~(status == `S7) ? 2'b00:
                         type == 2'b01 ? 2'b01 : 2'b10;
	assign error_code = format_type == 2'b00 ? 4'b0000 : error;
	
   always@(posedge clk) begin
        if(reset) begin
				digit <= 0;
				error <= 0;
            type <= 2'b00;
				isprime <= 0;
            cnt <= 0;
            status <= `S0;    
        end
        else begin 
            case (status)
                `S0: begin 
                    if (char == "^") status <= `S1;
                    else status <= status;
                end
                `S1:begin 
                    if("0" <= char && char <= "9") begin 
                        cnt <= cnt + 1;
                        if(cnt > 3) begin
									 error <= 0;
                            type <= 2'b00;
                            cnt <= 0;
                            if(char == "^") status <= `S1;
                            else status <= `S0;  
                        end
								digit <= (digit << 1) + (digit << 3) + char - "0";
                    end
                    else if (char == "@" && cnt <= 4 && cnt >= 1) begin 
                        status <= `S2;
                        cnt <= 0;
								for (i = 0 ; freq > (1 << (i + 1)) ; i = i + 1) isprime <= isprime;
								if (digit != (digit >> i << i)) 
									error <= error + 4'b0001;
								digit <= 0;
                    end
                    else begin 
								error <= 0;
                        type <= 2'b00;
                        cnt <= 0;
                        if(char == "^") status <= `S1;
                        else status <= `S0;
                    end
                end
                `S2: begin 
                    if(("0" <= char && char <= "9") || ("a" <= char && char <= "f")) begin 
                        cnt <= cnt + 1;
                        if (cnt > 7) begin 
									 error <= 0;
                            type <= 2'b00;
                            cnt <= 0;
                            if(char == "^") status <= `S1;
                            else status <= `S0;
                        end
								if ( "0" <= char && char <= "9" )
									digit <= char - "0" + (digit << 4);
								else begin
									digit <= (digit << 4) + char - "a" + 10;
								end
                    end
                    else if (char == ":" && cnt == 8) begin 
                        status <= `S3;
                        cnt <= 0;
								if (32'h00003000 > digit || digit > 32'h00004fff || digit != ((digit >> 2) << 2)) begin
									error <= error + 4'b0010;
								end
								digit <= 0;
                    end
                    else begin
								error <= 0;
                        type <= 2'b00;
                        cnt <= 0;
                        if(char == "^") status <= `S1;
                        else status <= `S0;
                    end
                end
                `S3: begin 
                    if(char == 8'd42) begin 
                        status <= `S4;
                        type <= 2'b10;
                    end
                    else if(char == "$") begin
                        status <= `S4;
                        type <= 2'b01;
                    end
                    else if(char != " ") begin 
								error <= 0;
                        type <= 2'b00;
                        cnt <= 0;
                        if(char == "^") status <= `S1;
                        else status <= `S0;
                    end
                end
                `S4: begin
                    if(type == 2'b01) begin
                        if("0" <= char && char <= "9" && isprime == 0) begin
                            cnt <= cnt + 1;
                            if(cnt > 3) begin
										  error <= 0;
                                type <= 2'b00;
                                cnt <= 0;
                                if(char == "^") status <= `S1;
                                else status <= `S0;  
                            end
									 digit <= char - "0" + (digit << 1) + (digit << 3);
                        end
                        else if (char == " " && cnt <= 4 && cnt >= 1) isprime <= 1;
                        else if (char == "<" && cnt <= 4 && cnt >= 1) begin 
                            status <= `S5;
                            cnt <= 0;
                            isprime <= 0;
									 if (digit < 0 || digit > 31) 
										error <= error + 4'b1000;
									 digit <= 0;
                        end
                        else begin 
									 error <= 0;
                            isprime <= 0;
                            type <= 2'b00;
                            cnt <= 0;
                            if(char == "^") status <= `S1;
                            else status <= `S0;
                        end
                    end
                    else if (type == 2'b10) begin 
                        if(("0" <= char && char <= "9") || ("a" <= char && char <= "f")) begin 
                            cnt <= cnt + 1;
                            if (cnt > 7) begin 
										  error <= 0;
                                type <= 2'b00;
                                cnt <= 0;
                                if(char == "^") status <= `S1;
                                else status <= `S0;
                            end
									 if ( "0" <= char && char <= "9" )
										 digit <= (digit << 4) + char - "0";
									 else begin
										 digit <= (digit << 4) + char - "a" + 10;
									 end
								end
                        else if (char == " " && cnt == 8);
                        else if (char == "<" && cnt == 8) begin 
                            status <= `S5;
                            cnt <= 0;
									 if (digit < 32'h00000000 || digit > 32'h00002fff || digit != ((digit >> 2) << 2)) begin
										 error <= error + 4'b0100;
									 end
									 digit <= 0;
                        end
                        else begin 
									 error <= 0;
                            type <= 2'b00;
                            cnt <= 0;
                            if(char == "^") status <= `S1;
                            else status <= `S0;
                        end
                    end
                end
                `S5: begin 
                    if(char == "=") status <= `S6;
                    else begin 
								error <= 0;
                        type <= 2'b00;
                        cnt <= 0;
                        if(char == "^") status <= `S1;
                        else status <= `S0;
                    end
                end
                `S6: begin 
                    if(("0" <= char && char <= "9") || ("a" <= char && char <= "f")) begin 
                        cnt <= cnt + 1;
                        if (cnt > 7) begin 
									 error <= 0;
                            type <= 2'b00;
                            cnt <= 0;
                            if(char == "^") status <= `S1;
                            else status <= `S0;
                        end
                    end
                    else if (char == "#" && cnt == 8) begin 
                        status <= `S7;
                        cnt <= 0;
                    end
                    else if (char == " " && cnt == 0);
                    else begin 
								error <= 0;
                        type <= 2'b00;
                        cnt <= 0;
                        if(char == "^") status <= `S1;
                        else status <= `S0;
                    end 
                end
                `S7: begin 
						  error <= 0;
                    type <= 2'b00;
                    if(char == "^") status <= `S1;
                    else status <= `S0;
                end
            endcase
        end
    end                   
endmodule