.eqv m1, $s0
.eqv n1, $s1
.eqv m2, $s2
.eqv n2, $s3
.eqv m3, $s4
.eqv n3, $s5
.eqv i1, $t0
.eqv j1, $t1
.eqv flag, $t2
.eqv n, $t3
.eqv i2, $t4
.eqv j2, $t5
.eqv sub1, $t6
.eqv sub2, $t7
.eqv ans, $a0
.eqv ik, $t8
.eqv jl, $t9

.macro scanf(%n)
li $v0, 5
syscall
move %n, $v0
.end_macro 

.macro print_n()
li $v0, 1
syscall
la $a0, space
li $v0, 4
syscall
li $a0, 0
.end_macro 

.macro print_enter()
la $a0, enter
li $v0, 4
syscall
li $a0, 0
.end_macro 

.macro getSub(%ans, %i, %j, %n)
mult %i, %n
mflo %ans
add %ans, %ans, %j
sll %ans, %ans, 2
.end_macro 

.macro matrixInput(%m, %n, %matrix)
li i1, 0
li j1, 0
for_i_begin:
slt flag, i1, %m
beq flag, $zero, for_i_end
	for_j_begin:
	slt flag, j1, %n
	beq flag, $zero, for_j_end
	getSub(n, i1, j1, %n) # * lie not hang
	li $v0, 5
	syscall
	sw $v0, %matrix(n)
	addi j1, j1, 1
	j for_j_begin
	for_j_end:
li j1, 0
addi i1, i1 ,1
j for_i_begin
for_i_end:
.end_macro 

.macro caculate(%ans, %i %j, %k, %l)
add ik, %i, %k
add jl, %j, %l
getSub(sub1, ik, jl, n1)
getSub(sub2, %k, %l, n2)
lw sub1, matrix1(sub1)
lw sub2, matrix2(sub2)
mult sub1, sub2
mflo n
add %ans, %ans, n
.end_macro 


.data
matrix1: .space 484
matrix2: .space 484
space: .asciiz " "
enter: .asciiz "\n"

.text
input_mn:
scanf(m1)
scanf(n1)
scanf(m2)
scanf(n2)
input_matrix:
matrixInput(m1, n1, matrix1)
matrixInput(m2, n2, matrix2)
li i1, 0
li j1, 0
sub m3, m1, m2
addi m3, m3, 1
sub n3, n1, n2
addi n3, n3, 1
calculation:
for_i_begin:
slt flag, i1, m3
beq flag, $zero, for_i_end
for_j_begin:
slt flag, j1, n3
beq flag, $zero, for_j_end
	for_k_begin:
	slt flag, i2, m2
	beq flag, $zero, for_k_end
	for_l_begin:
	slt flag, j2, n2
	beq flag, $zero, for_l_end
	
	caculate(ans, i1, j1, i2, j2)
	
	addi j2, j2, 1
	j for_l_begin
	for_l_end:
	li j2, 0
	addi i2, i2, 1
	j for_k_begin
	for_k_end:
	print_n()
	li i2, 0
	addi j1, j1, 1
	j for_j_begin
for_j_end:
print_enter()
li j1, 0
addi i1, i1, 1
j for_i_begin
for_i_end:
li $v0, 10
syscall
