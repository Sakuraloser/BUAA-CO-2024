.data 
matrix1: .space 256
matrix2: .space 256
space: .asciiz " "
enter: .asciiz "\n"

.macro matrix_input(%ans, %n) 
matrix_begin:
slt $t1, $t0, %n
beq $t1, $zero, matrix_end
li $v0, 5
syscall
sll $t2, $t0, 2
sw $v0, %ans($t2)
addi $t0, $t0, 1
j matrix_begin
matrix_end:
li $t0, 0
.end_macro 

.macro subn(%ans, %a, %b, %n)
mult %a, %n
mflo %ans
add %ans, %ans, %b
sll %ans, %ans, 2
.end_macro 

.text
input_n:
li $v0, 5
syscall
move $s0, $v0
mult $s0, $s0
mflo $a0

input:
matrix_input(matrix1, $a0)
matrix_input(matrix2, $a0)

li $t1, 0
li $t2, 0
li $a0, 0
matrix_mult:
for_i_begin:
slt $t3, $t0, $s0
beq $t3, $zero, for_i_end
	for_j_begin:
	slt $t3, $t1, $s0
	beq $t3, $zero, for_j_end
		for_k_begin:
		slt $t3, $t2, $s0
		beq $t3, $zero, for_k_end
		subn($t4, $t0, $t2, $s0)
		subn($t5, $t2, $t1, $s0)
		lw $t4, matrix1($t4)
		lw $t5, matrix2($t5)
		mult $t4, $t5
		mflo $t6
		add $a0, $a0, $t6
		addi $t2, $t2, 1
		j for_k_begin
		for_k_end:
	li $v0, 1
	syscall
	la $a0, space
	li $v0, 4
	syscall
	li $a0, 0
	li $t2, 0
	addi $t1, $t1, 1
	j for_j_begin
	for_j_end:
la $a0, enter
li $v0, 4
syscall
li $a0, 0
li $t1, 0
addi $t0, $t0, 1
j for_i_begin
for_i_end:
li $v0, 10
syscall

