# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fPIC -S -masm=intel c/total.c
total_inside:
    lea     eax, [rdi + 8*rdi]
    lea     eax, [rdi + 2*rax]
    cdqe
    imul    rcx, rax, 1374389535
    mov     rax, rcx
    shr     rax, 63
    sar     rcx, 37
    add     ecx, eax
    lea     eax, [rsi + 8*rsi]
    lea     eax, [rsi + 2*rax]
    cdqe
    imul    rax, rax, 1374389535
    mov     rdx, rax
    shr     rdx, 63
    sar     rax, 37
    add     eax, edx
    add     eax, ecx
    ret
