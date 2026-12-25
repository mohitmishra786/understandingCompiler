# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/distance.c
seventh:
    mov     rax, rdi
    add     rsi, rdx
    add     rcx, r8
    add     rcx, rsi
    add     rcx, r9
    sub     rax, rcx
    add     rax, qword ptr [rsp + 8]
    ret
