.eqv n, $s0
.eqv ten, $s1
.eqv e1, $s2
.eqv e2, $s3
.eqv max, $s4
.eqv i, $t0
.eqv k, $t1
.eqv l, $t2
.eqv flag, $t3
.eqv temp, $t4
.eqv subs, $t5
.eqv len_ans, $t6
.eqv len_num, $t7
.eqv len_res, $t8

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



.macro store(%arr, %l, %n)
addi temp, %n, 0
li %l, 0
begin_store:
beq temp, $0, return_store
div temp, ten
mfhi temp
sll subs, %l, 2
sw temp, %arr(subs)
addi %l, %l, 1
mflo temp
j begin_store
return_store:
.end_macro 

.macro multipleMul(%res, %a, %b, %l1, %l2, %l3)
li k, 0
li l, 0
li temp, 0
mul_1_begin:
slt flag, k, %l1
beq flag, $0, mul_1_end
sll subs, k, 2
lw e1, %a(subs)
	mul_2_begin:
	slt flag, l, %l2
	beq flag, $0, mul_2_end
	
	sll subs, l, 2
	lw e2, %b(subs)
	mult e1, e2
	mflo temp
	add subs, k, l
	sll subs, subs, 2
	lw e2, %res(subs)
	add e2, temp, e2
	sw e2, %res(subs)
	
	addi l, l, 1
	j mul_2_begin
	mul_2_end:
li l, 0
addi k, k, 1
j mul_1_begin
mul_1_end:
li k, 0
li temp, 0
add %l3, %l1, %l2
expand:
slt flag, k, %l3
beq flag, $0, expand_end

sll subs, k, 2
lw e1, %res(subs)
add e1, e1, temp
div e1, ten
mfhi e1
mflo temp
sw e1, %res(subs)

addi k, k, 1
j expand
expand_end:
bne e1, $0, return_mul
addi %l3, %l3, -1
return_mul:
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

store(num, len_num, i)
multipleMul(res, ans, num, len_ans, len_num, len_res)
movearray(ans, res, len_ans, len_res)
reset(res, len_res)

addi i, i, 1
j for_begin
for_end:
printAns()
li $v0, 10
syscall
