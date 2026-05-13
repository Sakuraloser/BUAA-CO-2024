.eqv m, $s0
.eqv n, $s1
.eqv begin_i, $s2
.eqv begin_k, $s3
.eqv end_i, $s4
.eqv end_k, $s5
.eqv save_i, $s6
.eqv save_k, $s7
.eqv flag, $t0
.eqv i, $t1
.eqv k, $t2
.eqv next, $t3
.eqv iswall, $t4
.eqv visited, $t5
.eqv ans, $a0

.macro scanf(%n)
li $v0, 5
syscall
move %n, $v0
.end_macro 

.macro push(%n)
sw %n, 0($sp)
addi $sp, $sp, -4
.end_macro 

.macro pop(%n)
addi $sp, $sp, 4
lw %n, 0($sp)
.end_macro

.macro getSub(%ans, %i, %k, %n)
mult %i, %n
mflo %ans
add %ans, %ans, %k
sll %ans, %ans, 2
.end_macro 

.macro matrixInput(%m, %n, %matrix)
li i, 0
li k, 0
for_i_begin:
slt flag, i, %m
beq flag, $zero, for_i_end
	for_k_begin:
	slt flag, k, %n
	beq flag, $zero, for_k_end
	getSub(next, i, k, %n) # * lie not hang
	li $v0, 5
	syscall
	sw $v0, %matrix(next)
	addi k, k, 1
	j for_k_begin
	for_k_end:
li k, 0
addi i, i ,1
j for_i_begin
for_i_end:
.end_macro 

.data
matrix: .space 256
iswalk: .space 256

.text
scanf(m)
scanf(n)
matrixInput(m, n, matrix)
scanf(begin_i)
scanf(begin_k)
scanf(end_i)
scanf(end_k)
addi i, begin_i, -1
addi k, begin_k, -1
addi end_i, end_i, -1
addi end_k, end_k, -1
jal dfs
li $v0, 1
syscall
li $v0, 10
syscall

dfs:
push($ra)
push(save_i)
push(save_k)
move save_i, i
move save_k, k
getSub(next, save_i, save_k, n)
li visited, 1
sw visited, iswalk(next)
if_arrive:
bne save_i, end_i, if_1
bne save_k, end_k, if_1
nop
addi ans, ans, 1
jal return
nop
if_1: # if(i+1 < m && a[i+1][j] == 0)
addi i, save_i, 1
addi k, save_k, 0
slt flag, i, m
beq flag, $0, if_2
nop
getSub(next, i, k, n)
lw iswall, matrix(next)
bne iswall, $0, if_2
lw visited, iswalk(next)
bne visited, $0, if_2
nop
jal dfs
if_2: # if(i-1 >= 0 && a[i-1][j] == 0)
addi i, save_i, -1
addi k, save_k, 0
slt flag, i, $0
bne flag, $0, if_3
nop
getSub(next, i, k, n)
lw iswall, matrix(next)
bne iswall, $0, if_3
lw visited, iswalk(next)
bne visited, $0, if_3
nop
jal dfs
if_3: # if(j + 1 < n && a[i][j+1] == 0)
addi i, save_i, 0
addi k, save_k, 1
slt flag, k, n
beq flag, $0, if_4
nop
getSub(next, i, k, n)
lw iswall, matrix(next)
bne iswall, $0, if_4
lw visited, iswalk(next)
bne visited, $0, if_4
nop
jal dfs
if_4: # if(j -1 1 >= 0 && a[i][j+1] == 0)
addi i, save_i, 0
addi k, save_k, -1
slt flag, k, $0
bne flag, $0, return
nop
getSub(next, i, k, n)
lw iswall, matrix(next)
bne iswall, $0, return
lw visited, iswalk(next)
bne visited, $0, return
nop
jal dfs
return:
getSub(next, save_i, save_k, n)
li visited, 0
sw visited, iswalk(next)
pop(save_k)
pop(save_i)
pop($ra)
jr $ra
