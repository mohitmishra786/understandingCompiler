# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/list.c
list_length:
    xor     eax, eax
    test    rdi, rdi
    je      .LBB0_3
.LBB0_1:
    inc     rax
    mov     rdi, qword ptr [rdi + 8]
    test    rdi, rdi
    jne     .LBB0_1
.LBB0_3:
    ret
