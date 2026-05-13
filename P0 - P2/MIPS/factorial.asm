.eqv n, $s0
.eqv ten, $s1
.eqv num, $s2
.eqv width, $s3
.eqv l1, $s4
.eqv l2, $s5
.eqv isprime, $s6
.eqv max, $s7
.eqv len_ans, $t0
.eqv i, $t1
.eqv flag, $t2
.eqv e1, $t3
.eqv e2, $t8
.eqv k, $t6
.eqv subs, $t7
.eqv temp, $t4
.eqv t, $t9

.macro scanf(%n)
li $v0, 5
syscall
move %n, $v0
.end_macro 

.macro printf(%n)
add $a0, %n, 0
li $v0, 1
syscall
.end_macro 

.macro printAns() 
addi k, len_ans, -1
for_print_begin:
slt flag, k, $0
bne flag, $0, for_print_end
sll subs, k, 2
lw e1, ans(subs)
printf(e1)
addi k, k, -1
j for_print_begin
for_print_end:
.end_macro 

.macro getMax(%max, %l1, %l2)
bgt %l2, %l1, l2bigger
nop
addi %max, %l1, 0
j returnMax
l2bigger:
addi %max, %l2, 0
returnMax:
.end_macro 

.macro multipleAdd(%ans, %a, %b, %l1, %l2, %lr)
li k, 0
li temp, 0
getMax(max, %l1, %l2)
for_add:
slt flag, k, max
beq flag, $0, for_add_end
nop
sll subs, k, 2
lw e1, %a(subs)
lw e2, %b(subs)
add e1, e1, e2
add e1, e1, temp
slt isprime, e1, ten
bne isprime, $0, less
nop
div e1, ten
mfhi e1
mflo temp
sw e1, %ans(subs)
j k_add
less:
li temp, 0
sw e1, %ans(subs)
k_add:
addi k, k, 1
j for_add
nop
for_add_end:
addi %lr, max, 0
bne isprime, $0, return_add
nop
sll subs, k, 2
sw temp, %ans(subs)
addi %lr, %lr, 1
return_add:
.end_macro 

.macro multipleMul(%ans, %a, %n, %l, %zero, %r)
li k, 0
beq %n, $zero, iszero
nop
li temp, 0
for_mult_begin:
slt flag, k, %l
beq flag, $0, for_mult_end
nop
sll subs, k ,2
lw e1, %a(subs)
mult e1, %n
mflo e1
add e1, e1, temp
slt isprime, e1, ten
bne isprime, $0, lessthan10
nop
div e1,ten
mfhi e1
mflo temp
add subs, k, %zero
sll subs, subs, 2
sw e1, %ans(subs)
j add_k
lessthan10:
li temp, 0
add subs, k, %zero
sll subs, subs, 2
sw e1, %ans(subs)
add_k:
addi k, k ,1
j for_mult_begin
for_mult_end:
addi %r, %l, 0
bne isprime, $0, addzero
nop
add subs, %l, %zero
sll subs, subs, 2
sw temp, %ans(subs)
addi %r, %r, 1
addzero:
add %r, %r, %zero
j return
nop
iszero:
for_reset_begin:
slt flag, k, %l
beq flag, $0, for_reset_end
sll subs, k, 2
sw $zero, %ans(subs)
addi k, k, 1
j for_reset_begin
for_reset_end:
li %r, 0
return:
.end_macro 

.macro reset(%a, %l)
li k, 0
reset_begin:
slt flag, k, %l
beq flag, $0, reset_end
sll subs, k, 2
sw $0, %a(subs)
addi k, k, 1
j reset_begin
reset_end:
li %l, 0
.end_macro 

.macro movearray(%arr1, %arr2, %l1, %l2)
getMax(max, %l1, %l2)
addi %l1, %l2, 0
li k, 0
move_begin:
slt flag, k, max
beq flag, $0, move_end
sll subs, k, 2
lw e1, %arr2(subs)
sw e1, %arr1(subs)
addi k, k, 1
j move_begin
move_end:
.end_macro 

.data
ans: .space 4000
mid: .space 4000
result: .space 4000
space: .asciiz  " "

.text
scanf(n)

initial:
li ten, 10
li i, 1
sw i, ans
li len_ans, 1

for_begin:
sle flag, i, n
beq flag, $0, for_end
addi t, i, 0
mult_begin:
beq t, $0, mult_end
nop

div t, ten
mfhi num
multipleMul(mid, ans, num, len_ans, width, l1)
multipleAdd(result, result, mid, l2, l1, l2)
reset(mid, l1)

div t, ten
mflo t
addi width, width, 1
j mult_begin
mult_end:
movearray(ans, result, len_ans, l2)
reset(result, l2)
li width, 0
addi i, i, 1
j for_begin
for_end:
printAns()
li $v0, 10
syscall
