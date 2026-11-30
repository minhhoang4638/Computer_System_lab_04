# Listing 1 - times4 calls twice
#Student Name: Nguyễn Minh Hoàng

.data
msg:    .asciiz "Score out of 100: "

.text
.globl main

main:
    addi $a0, $zero, 18
    jal  times4
    add  $s0, $v0, $zero
    li   $v0, 4
    la   $a0, msg
    syscall
    li   $v0, 1
    add  $a0, $s0, $zero
    syscall
    li   $v0, 10
    syscall

# times4(x): returns 4 * x in $v0 by calling twice two times
times4:
    addi $sp, $sp, -4
    sw   $ra, 0($sp)
    jal  twice
    add  $a0, $v0, $zero
    jal  twice
    lw   $ra, 0($sp)
    addi $sp, $sp, 4
    jr   $ra

# twice(x): returns x + x in $v0 (a leaf procedure)
twice:
    add  $v0, $a0, $a0
    jr   $ra
