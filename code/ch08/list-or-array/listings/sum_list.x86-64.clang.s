# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/sums.c
sum_list:
    xor     eax, eax
    test    rdi, rdi
    je      .LBB0_3
.LBB0_1:
    add     rax, qword ptr [rdi + 8]
    mov     rdi, qword ptr [rdi]
    test    rdi, rdi
    jne     .LBB0_1
.LBB0_3:
    ret
