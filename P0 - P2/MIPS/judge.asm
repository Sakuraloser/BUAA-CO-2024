.eqv n, $s0
.eqv subn, $t0
.eqv begin, $t1
.eqv end, $t2
.eqv i, $t3
.eqv flag, $t4
.eqv half, $t5
.eqv ans, $a0

.data
array: .space  80

.text
input_n:
li $v0, 5
syscall
move n, $v0
input_array:
slt flag, i, n
beq flag, $zero, decide
li $v0, 12
syscall
sll subn, i, 2
sb $v0, array(subn)
addi i, i, 1
j ,input_array
decide:

li i, 2
div n, i
mflo half
li i, 0
li ans, 1

for:
slt flag, i, half
beq flag, $zero, print
sll begin, i, 2
lb begin, array(begin)
sub end, n, i
subi end, end ,1
sll end, end, 2
lb end, array(end)
bne begin, end, no
addi i, i ,1
j for
no:
li ans, 0
print:
li $v0, 1
syscall
li $v0, 10
syscall