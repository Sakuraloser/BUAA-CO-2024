.eqv n, $s0
.eqv rigister, $s1
.eqv i, $t0
.eqv flag, $t1
.eqv index, $t2
.eqv element, $t3
.eqv temp, $t4

.macro scanf(%n)
li $v0, 5
syscall
move %n, $v0
.end_macro 

.macro print_num(%n)
add $a0, $a0, %n
li $v0, 1
syscall
li $a0, 0
.end_macro 

.macro print_ch(%c)
la $a0, %c
li $v0, 4
syscall
li $a0, 0
.end_macro 

.macro pop(%n)
lw %n, 0($sp)
add $sp, $sp, 4
.end_macro 

.macro push(%n)
add $sp, $sp, -4
sw %n, 0($sp)
.end_macro 

.data
symbol: .space 28
array: .space 28
enter: .asciiz "\n"
space: .asciiz " "

.text
scanf(n)
jal FullArray
li $v0, 10
syscall

FullArray:
push($ra)
push(rigister)
move rigister, index
if_1:
slt flag, index, n
bgt flag, $0, else_1
nop
li i, 0
for_1_begin:
slt flag, i, n
beq flag, $0, for_1_end
nop
sll temp, i, 2
lw element, array(temp)
print_num(element)
print_ch(space)
addi i, i, 1
j for_1_begin
for_1_end:
print_ch(enter)
pop(rigister)
pop($ra)
jr $ra
else_1:
li i, 0
for_2_begin:
slt flag, i, n
beq flag, $0, for_2_end
nop
if_2:
sll temp, i, 2
lw element, symbol(temp)
bne element, $0, else_2
nop
sll temp, rigister, 2
addi element, i, 1
sw element, array(temp)
li element, 1
sll temp, i, 2
sw element, symbol(temp)
push($ra)
push(i)
addi index, rigister, 1
jal FullArray
pop(i)
pop($ra)
li element, 0
sll temp, i, 2
sw element, symbol(temp)
else_2:
addi i, i, 1
j for_2_begin
for_2_end:
pop(rigister)
pop($ra)
jr $ra