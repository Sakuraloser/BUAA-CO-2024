.eqv n, $s0
.eqv ten, $s1
.eqv e1, $s2
.eqv max, $s4
.eqv i, $t0
.eqv k, $t1
.eqv flag, $t3
.eqv temp, $t4
.eqv subs, $t5
.eqv len_ans, $t6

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

.macro multipleMul(%res, %l, %n)
li k, 0
li temp, 0
mul_begin:
slt flag, k, %l
beq flag, $0, mul_end
	
sll subs, k, 2
lw e1, %res(subs)
mult e1, %n
mflo e1
add e1, e1, temp
div e1, ten
mfhi e1
mflo temp
sw e1, %res(subs)

addi k, k, 1
j mul_begin
mul_end:
expand:
beq temp, $0, return_mul
div temp, ten
mfhi e1
mflo temp
sll subs, %l, 2
sw e1, %res(subs)
addi %l, %l, 1
j expand
return_mul:
.end_macro 

.data
ans: .space 4000
num: .space 4000
res: .space 4000

.text
scanf(n)

initial:
li i, 1
sw i, ans
li len_ans, 1
li ten, 10

for_begin:
sle flag, i, n
beq flag, $0, for_end

multipleMul(ans, len_ans, i)

addi i, i, 1
j for_begin
for_end:
printAns()
li $v0, 10
syscall
