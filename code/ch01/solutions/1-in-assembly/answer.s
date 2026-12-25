# 3 * a + b is a + 2 * a + b. The brackets of one lea hold a register, a
# second register times 1, 2, 4 or 8, and a constant. So a + 2 * a fits, and
# b needs an addition of its own.
#
# Common wrong answer: lea rax, [rdi*3+rsi]. A factor of 3 does not exist, and
# the assembler refuses the line.
        .intel_syntax noprefix
        .globl  three_and_one
        .text
three_and_one:
        lea     rax, [rdi+rdi*2]
        add     rax, rsi
        ret
        .section .note.GNU-stack, "", @progbits
