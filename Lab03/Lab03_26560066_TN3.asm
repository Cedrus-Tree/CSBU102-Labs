# Listing 5 - count_pass, to be added to your TN3 file
# count_pass(addr = $a0, n = $a1, mark = $a2): count of words >= mark
.data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
classB: .word 45, 81, 66, 50, 92, 38, 70, 59
msgA:   .asciiz "Class A passed: "
msgB:   .asciiz "Class B passed: "
nl:     .asciiz "\n"

.text
.globl main
main:
    la   $a0, classA        
    addi $a1, $zero, 10        
    addi $a2, $zero, 79
    jal  count_pass             
    la   $a0, msgA
    add  $a1, $v0, $zero
    jal  show
    la   $a0, classB
    addi $a1, $zero, 8
    jal  count_pass             
    la   $a0, msgB
    add  $a1, $v0, $zero
    jal  show
    li   $v0, 10
    syscall

count_pass:
    addi $v0, $zero, 0          # count = 0
    addi $t0, $zero, 0          # i = 0
cp_loop:
    # >>> leave the loop (go to cp_end) when i >= n
    slt $t1, $t0, $a1
    beq $t1, $zero, cp_end
    # >>> $t3 = element i (its address is $a0 + 4 * i)
    lw $t3, 0($a0)
    addi $a0, $a0, 4
    # >>> if $t3 >= mark, count = count + 1
    slt $t2, $t3, $a2
    bne $t2, $zero, cp_next
    addi $v0, $v0, 1
    j cp_next
cp_next:
    addi $t0, $t0, 1            # i = i + 1
    j    cp_loop
cp_end:
    jr   $ra
    
show:
    li   $v0, 4         
    syscall
    li   $v0, 1
    add  $a0, $a1, $zero
    syscall
    li   $v0, 4
    la   $a0, nl
    syscall
    jr   $ra

