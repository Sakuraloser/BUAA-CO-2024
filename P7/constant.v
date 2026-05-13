// Op
// cal_r
`define op_R 6'b000000
// cal_i
`define op_ori 6'b001101
`define op_lui 6'b001111
`define op_addi 6'b001000
`define op_andi 6'b001100
// load
`define op_lw 6'b100011
`define op_lb 6'b100000
`define op_lh 6'b100001
// store
`define op_sw 6'b101011
`define op_sb 6'b101000
`define op_sh 6'b101001
// b_jump
`define op_bne 6'b000101
`define op_beq 6'b000100
// j
`define op_jal 6'b000011
// cop0
`define op_cop0 6'b010000
// func
`define func_nop 6'b000000
`define func_add 6'b100000
`define func_sub 6'b100010
`define func_jr 6'b001000
`define func_and 6'b100100
`define func_or 6'b100101
`define func_slt 6'b101010
`define func_sltu 6'b101011
`define func_mult 6'b011000
`define func_multu 6'b011001
`define func_div 6'b011010
`define func_divu 6'b011011
`define func_mflo 6'b010010
`define func_mfhi 6'b010000
`define func_mtlo 6'b010011
`define func_mthi 6'b010001
`define func_syscall 6'b001100
`define func_eret 6'b011000
// rs
`define rs_mtc0 5'b00100
`define rs_mfc0 5'b00000
// ALUOp
`define ALUadd 4'b0001
`define ALUsub 4'b0010
`define ALUor 4'b0011
`define ALUlui 4'b0100
`define ALUand 4'b0101
`define ALUslt 4'b0110
`define ALUsltu 4'b0111
`define ALUrt 4'b1000
// CMPOp
`define CMPbeq 3'b001
`define CMPbne 3'b010
// NPCOp
`define NPCcommon 3'b00 
`define NPCb_jump 3'b001 
`define NPCjal 3'b010
`define NPCjr 3'b011
`define NPCeret 3'b100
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
// MemType
`define Memword 2'b01
`define Membyte 2'b10
`define Memhalf 2'b11
// BEOp
`define BEnone 3'b000
`define BEbyte_unsigned 3'b001
`define BEbyte_signed 3'b010
`define BEhalf_unsigned 3'b011
`define BEhalf_signed 3'b100
// byte
`define byte0 2'b00
`define byte1 2'b01
`define byte2 2'b10
`define byte3 2'b11
// half
`define half0 2'b00
`define half1 2'10
// MDU
`define MDUmult 3'b001
`define MDUmultu 3'b010
`define MDUdiv 3'b011
`define MDUdivu 3'b100
`define MDUmtlo 3'b101
`define MDUmthi 3'b110
// CP0
`define CP0sr 5'd12
`define CP0cause 5'd13
`define CP0epc 5'd14
`define CP0prid 5'd15
// ExcCode
`define ExcNone 5'd0
`define ExcInt 5'd0
`define ExcAdEL 5'd4
`define ExcAdES 5'd5
`define ExcSyscall 5'd8
`define ExcRI 5'd10
`define ExcOv 5'd12
// addr
`define addr_data_low 32'h00000000
`define addr_data_high 32'h00002fff
`define addr_inst_low 32'h00003000
`define addr_inst_high 32'h00006fff
`define addr_tc0_low 32'h00007f00
`define addr_tc0_high 32'h00007f0b
`define addr_tc1_low 32'h00007f10
`define addr_tc1_high 32'h00007f1b
`define addr_int_low 32'h00007f20
`define addr_int_high 32'h00007f23