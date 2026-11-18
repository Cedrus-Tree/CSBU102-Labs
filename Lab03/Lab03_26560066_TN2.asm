# Listing 3 - clamp(x, lo, hi)
.text
.globl main
main:
    li   $v0, 5                 # read an integer x into $v0
    syscall
    add  $a0, $v0, $zero        # argument 1: x
    addi $a1, $zero, 0          # argument 2: lo = 0
    addi $a2, $zero, 100        # argument 3: hi = 100
    jal  clamp
    add  $a0, $v0, $zero        # print the result
    li   $v0, 1
    syscall
    li   $v0, 10
    syscall
 
# clamp(x = $a0, lo = $a1, hi = $a2): returns x limited to [lo, hi] in $v0
clamp:
    slt $t0, $a0, $a1
    bne $t0, $zero, lo
    
    slt $t0, $a2, $a0
    bne $t0, $zero, hi
    
    add $v0, $zero, $a0
    j done
lo:
    add $v0, $zero, $a1
    j done
hi:
    add $v0, $zero, $a2
    j done
done:
    jr   $ra
