.data
array: .word 1,2,3,4,5 #define array
maxNum: .word 0 #define maxNum

.text
main:
	la $t0, array # store array in $t0
	lw $t1, maxNum # store maxNum in $t1
	li $t2, 0 # count 0
	li $t3, 4 # maxCount 4
loop:
	bgt $t2, $t3, end_loop # if t2 > t3 goto end_loop
	sll $t4, $t2, 2 # make the value is 4 multiple (logical move) 
					# subscript of array, equal to n + 4 each time
	add $t5, $t0, $t4 #  get a element of array int0 $t5
	lw $t6, 0($t5) # value $t5 into $t6
	ble $t1, $t6, update_maxNum # if t1 <= t6 goto update
	addi $t2, $t2, 1 # t2++
	j loop
	
update_maxNum:
	move $t1, $t6 #value of t6 into t1
	addi $t2, $t2, 1 
	j loop
	
end_loop:
	sw $t1, maxNum
	li $v0, 1
	lw $a0, maxNum
	syscall
	li $v0, 10
	syscall