.macro getLeap_matrix(%ans, %a, %b, %c)
	addi %a, %a, -1
	mult %a, %c
	mflo %ans
	addi %a, %a, 1
	add %ans, %ans, %b
	add %ans, %ans, -1
	sll %ans, %ans, 2
.end_macro

.macro push(%src)
	addi $sp, $sp, -4
	sw %src, 0($sp)
.end_macro

.macro pop(%des)
	lw %des, 0($sp)
	addi $sp, $sp, 4
.end_macro

.data
matrix: .space 400
visited: .space 50
li $t6, 0 #ans

.text
input_n:
li $v0, 5
syscall
move $s0, $v0 #n
li $v0, 5
syscall
move $s1, $v0 #m
input_matix_data:
	li $t0, 0
	li $t4, 1
in_begin:
	beq $t0, $s1, in_end
	nop
	li $v0, 5
	syscall
	move $t1, $v0
	li $v0, 5
	syscall
	move $t2, $v0
	getLeap_matrix($t3, $t1, $t2, $s0)
	sw $t4, matrix($t3)
	getLeap_matrix($t3, $t2, $t1, $s0)
	sw $t4, matrix($t3)
	addi $t0, $t0, 1
	j in_begin
	nop
in_end:
	li $t0, 1
	li $t3, 0
	
jal dfs
addi $a0, $t6, 0
li $v0, 1
syscall
end:
li $v0, 10
syscall
	
dfs:
	#in_stack
	push($ra)
	push($a0)
	move $a0, $t0
	addi $t3, $a0, -1
	sll $t3, $t3, 2 # $t0 prsent point
	sw $t4, visited($t3) #initialize
	li $t5, 1 # flag
	li $t2, 1 # i
	for_visited_begin: #wheter visit all points
	bgt $t2, $s0, for_visited_end
	nop
	addi $t3, $t2, -1
	sll $t3, $t3, 2
	lw $t1, visited($t3) # visited[i]
	and $t5, $t5, $t1
	addi $t2, $t2, 1
	j for_visited_begin
	nop
	for_visited_end:
	#whther return
	if_return_begin:
	beq $t5, $zero, if_return_end
	nop
	getLeap_matrix($t3, $a0, 1, $s0)
	lw $t1, matrix($t3)
	beq $t1, $zero, if_return_end
	nop
	li $t6, 1
	#out_stack
	pop($a0)
	pop($ra)
	#return
	jr $ra
	nop
	if_return_end:
	# recursion
	li $t2, 1
	for_recursion_begin:
	bgt $t2, $s0, for_recursion_end
	nop
	if_1_recursion:
	addi $t3, $t2, -1
	sll $t3, $t3, 2
	lw $t5, visited($t3)
	bne $t5, $zero, if_recursion_end
	nop
	if_2_recursion:
	getLeap_matrix($t3, $a0, $t2, $s0)
	lw $t5, matrix($t3)
	beq $t5, $zero, if_recursion_end
	nop
	add $t0, $t2, 0
	push($t2)
	jal dfs
	pop($t2)
	nop
	if_recursion_end:
	addi $t2, $t2, 1
	j for_recursion_begin
	nop
	for_recursion_end:
	addi $t3, $a0, -1
	sll $t3, $t3, 2
	sw $zero, visited($t3)
	pop($a0)
	pop($ra)
	jr $ra
	nop
	
	
	
	
