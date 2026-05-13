.text

input:
	li $v0, 5
	syscall
	move $t0, $v0
	
#if (year % 400 == 0 || (year % 4 == 0 && year % 100 != 0))
if_1_begin:
	li $t1, 400
	div $t0, $t1
	mfhi $t1
	bgtz $t1, if_1_else # % 400 == 0 is
	nop
	j isend
	nop
	if_1_else:
	if_2_begin:
	li $t1, 4
	div $t0, $t1
	mfhi $t1
	bgtz $t1, noend # % 4 != 0 no 
	nop
	if_3_begin:
	li $t1, 100
	div $t0, $t1
	mfhi $t1
	bgtz $t1, isend
	nop
	j noend
	
isend:	
	li $a0, 1
	j print
	nop
noend:
	li $a0, 0
	j print
	nop
	
print:
	li $v0, 1
	syscall
	li $v0, 10
	syscall
