# Exercise 2: this function returns price + tax(price). It gives the right
# result, and its caller breaks. Find the rule that it violates and repair it.
        .intel_syntax noprefix
        .globl  with_tax
        .text
with_tax:
        sub     rsp, 8
        mov     rbx, rdi
        call    tax
        add     rax, rbx
        add     rsp, 8
        ret
        .section .note.GNU-stack, "", @progbits
