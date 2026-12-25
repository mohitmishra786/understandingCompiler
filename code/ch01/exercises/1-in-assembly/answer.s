# Exercise 1: write this function in assembly, with at most three
# instructions and without a multiplication:
#
#     long three_and_one(long a, long b) { return 3 * a + b; }
#
# a is in rdi, b is in rsi, and the result goes into rax. This attempt
# forgets a part of the sum.
        .intel_syntax noprefix
        .globl  three_and_one
        .text
three_and_one:
        lea     rax, [rdi+rsi]
        ret
        .section .note.GNU-stack, "", @progbits
