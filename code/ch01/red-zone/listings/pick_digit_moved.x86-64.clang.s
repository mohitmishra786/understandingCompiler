# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -mno-red-zone -S -masm=intel c/leaf.c
pick_digit:
    sub     rsp, 24
    movaps  xmm0, xmmword ptr [rip + .L__const.pick_digit.digits]
    movaps  xmmword ptr [rsp], xmm0
    and     edi, 3
    mov     eax, dword ptr [rsp + 4*rdi]
    add     rsp, 24
    ret
.L__const.pick_digit.digits:
    .long   3
    .long   1
    .long   4
    .long   1
