// Op
`define op_R 6'b000000
`define op_ori 6'b001101
`define op_lui 6'b001111
`define op_lw 6'b100011
`define op_sw 6'b101011
`define op_lb 6'b100000
`define op_sb 6'b101000
`define op_beq 6'b000100
`define op_jal 6'b000011
// func
`define func_add 6'b100000
`define func_sub 6'b100010
`define func_jr 6'b001000
// ALUOp
`define ALUadd 4'b0001
`define ALUsub 4'b0010
`define ALUor 4'b0011
`define ALUlui 4'b0100
`define ALUsign1 4'b0101
`define ALUsign2 4'b0110
`define ALUsign3 4'b0111
// CMPOp
`define CMPbeq 3'b001
`define CMPsign1 3'b010
// NPCOp
`define NPCcommon 3'b00 
`define NPCbeq 3'b001 
`define NPCjal 3'b010
`define NPCjr 3'b011
`define NPCsign1 3'b100
`define NPCsign2 3'b101
`define NPCsign3 3'b110
// 
`define ra 5'd31
//Stall
// T_nuse
`define T_use_NPC 2'b00
`define T_use_ALU 2'b01
`define T_use_DM 2'b10
`define T_use_Write 2'b11
// if
`define true 1'b1
`define false 1'b0
