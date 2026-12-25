# rbx belongs to the caller. A function may use it only if it restores the old
# value. push saves it, and pop brings it back in front of ret.
#
# The push also takes the place of `sub rsp, 8`: it moves rsp by 8, so rsp is
# a multiple of 16 at the call.
#
# Common wrong answer: use rcx in place of rbx. The function then follows the
# rule for rbx, but tax may destroy rcx, and the sum is wrong on some days.
        .intel_syntax noprefix
        .globl  with_tax
        .text
with_tax:
        push    rbx
        mov     rbx, rdi
        call    tax
        add     rax, rbx
        pop     rbx
        ret
        .section .note.GNU-stack, "", @progbits
