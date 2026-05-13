.macro leapScript(%ans, %a, %b, %c)
	addi %a, %a, -1
	mult %a, %c
	addi %a, %a, 1
	mflo %ans
	add %ans, %ans, %b 
	subi %ans, %ans, 1
	sll %ans, %ans, 2
.end_macro 

.data
	array: .space 2500
	enter: .asciiz "\n"
	space: .asciiz " "
	
.text
input_n:
	li $t0, 1
	li $t1, 1
	li $t2, 0
	li $v0, 5
	syscall
	move $s0, $v0
	li $v0, 5
	syscall
	move $s1, $v0
	mult $s0,$s1
	mflo $s2 #number of array
	
input_array:
	for_1_begin:
		sle $t3, $t0, $s0
		beq $t3, $zero, for_1_end
		nop
		for_2_begin:
			sle $t3, $t1, $s1
			beq $t3, $zero, for_2_end
			nop
			leapScript($t2, $t0, $t1, $s1)
			li $v0, 5
			syscall
			sw $v0, array($t2)
			addi $t1, $t1, 1
			j for_2_begin
			nop
		for_2_end:
			li $t1, 1
			addi $t0, $t0, 1
			j for_1_begin
			nop
	for_1_end:
	li $t0, 0

output_array:
	addi $t0, $s0, 0
	addi $t1, $s1, 0
	for_3_begin:
		beq $t0, $zero, for_3_end
		nop
		for_4_begin:
			beq $t1, $zero, for_4_end
			nop
			leapScript($t2, $t0, $t1, $s1)
			lw $a0, array($t2)
			beq $a0, $zero, continue
			nop
			addi $a0, $t0, 0
			li $v0, 1
			syscall
			la $a0, space
			li $v0, 4
			syscall
			addi $a0, $t1, 0
			li $v0, 1
			syscall
			la $a0, space
			li $v0, 4
			syscall
			lw $a0, array($t2) 
			li $v0, 1
			syscall
			la $a0, enter
			li $v0, 4
			syscall
			continue:
			addi $t1, $t1, -1
			j for_4_begin
			nop
		for_4_end:
			addi $t1, $s1, 0 
			subi $t0, $t0, 1
			j for_3_begin
			nop
	for_3_end:
		li $v0, 10
		syscall


		
	
			
			
		
		
		
	