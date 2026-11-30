# Listing 1 - times4 calls twice (this version has an error)
.data
msg:    .asciiz "Score out of 100: "
.text
.globl main
main:
    addi $a0, $zero, 18     # quiz score out of 25
    jal  times4             # $v0 = times4(18)
    add  $s0, $v0, $zero    # keep the result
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
    sw   $ra, 0($sp)       # lýu $ra vào stack
    jal  twice
    add  $a0, $v0, $zero
    jal  twice
    lw   $ra, 0($sp)       # khôi ph?c $ra
    addi $sp, $sp, 4       # tr? l?i ch? trên stack
    jr   $ra
# twice(x): returns x + x in $v0 (a leaf procedure)
twice:
    add  $v0, $a0, $a0
    jr   $ra
