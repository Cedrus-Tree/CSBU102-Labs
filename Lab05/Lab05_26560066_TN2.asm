# Listing 2 - a small instruction decoder
        .data
code:   .word 0x8E09FFFC    # the machine code to decode
mOp:    .asciiz "op    = "
mRs:    .asciiz "rs    = "
mRt:    .asciiz "rt    = "
mRd:    .asciiz "rd    = "
mFun:   .asciiz "funct = "
mImm:   .asciiz "imm   = "
nl:     .asciiz "\n"
        .text
        .globl main
main:
    la   $t0, code
    lw   $s0, 0($t0)        # $s0 = the 32-bit machine code
    srl  $a1, $s0, 26       # op: bits 31-26
    la   $a0, mOp
    jal  show
    srl  $a1, $s0, 21       # rs: bits 25-21 ...
    andi $a1, $a1, 31       # ... keep 5 bits
    la   $a0, mRs
    jal  show
    # >>> rt: bits 20-16 of $s0
    srl  $a1, $s0, 16     
    andi $a1, $a1, 31    
    la   $a0, mRt
    jal  show
    # >>> rd: bits 15-11 of $s0
    srl  $a1, $s0, 11     
    andi $a1, $a1, 31    
    la   $a0, mRd
    jal  show
    # >>> funct: bits 5-0 of $s0 (no shift needed)
    andi $a1, $s0, 63    
    la   $a0, mFun
    jal  show
    # >>> imm: bits 15-0 of $s0 (no shift needed)     
    andi $a1, $s0, 65535    
    la   $a0, mImm
    sll $a1, $a1, 16
    sra $a1, $a1, 16
    jal  show
    li   $v0, 10
    syscall
# show(msg = $a0, value = $a1): prints the message, the value and a new line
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
    