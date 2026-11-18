.data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
classB: .word 45, 81, 66, 50, 92, 38, 70, 59
msgA:   .asciiz "Class A: "
msgB:   .asciiz "Class B: "
nl:     .asciiz "\n"

.text
.globl main
main:
    la $a0, classA	
    addi $a1, $zero, 10
    jal min_max
    
    
    add  $s0, $v0, $zero     
    add  $s1, $v1, $zero
    
    li $v0 4
    la $a0, msgA
    syscall 
    li   $v0, 1
    add $a0, $s0, $zero
    syscall
    li   $v0, 11              
    addi $a0, $zero, 32
    syscall
    li   $v0, 1
    add $a0, $s1, $zero
    syscall
    
    li $v0, 4
    la $a0, nl
    syscall 
    
    
    la $a0, classB	
    addi $a1, $zero, 8
    jal min_max
    
    
    add  $s0, $v0, $zero     
    add  $s1, $v1, $zero
    
    li $v0 4
    la $a0, msgB
    syscall 
    li   $v0, 1
    add $a0, $s0, $zero
    syscall
    li   $v0, 11        
    addi $a0, $zero, 32
    syscall
    li   $v0, 1
    add $a0, $s1, $zero
    syscall
    
    li   $v0, 10
    syscall

min_max:
    lw $v0, 0($a0)
    add $v1, $v0, $zero
    addi $t0, $zero, 1

loop:
    slt $t1, $t0, $a1
    beq $t1, $zero, out
    addi $a0, $a0, 4
    lw $t2, 0($a0)

    slt $t3, $t2, $v0
    beq $t3, $zero, elseMin
    add $v0, $t2, $zero
elseMin:
    slt $t3, $v1, $t2
    beq $t3, $zero, elseMax
    add $v1, $t2, $zero
elseMax:
    addi $t0, $t0, 1
    j loop

out:
    jr   $ra 
