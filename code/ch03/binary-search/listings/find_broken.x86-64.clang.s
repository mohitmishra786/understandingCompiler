# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/search.c
find_broken:
    dec     rsi
    xor     ecx, ecx
    jmp     .LBB0_1
.LBB0_4:
    dec     rax
    mov     rsi, rax
    cmp     rcx, rsi
    ja      .LBB0_6
.LBB0_1:
    lea     rax, [rsi + rcx]
    shr     rax
    mov     r8d, dword ptr [rdi + 4*rax]
    cmp     r8d, edx
    je      .LBB0_7
    jge     .LBB0_4
    inc     rax
    mov     rcx, rax
    cmp     rcx, rsi
    jbe     .LBB0_1
.LBB0_6:
    mov     rax, -1
.LBB0_7:
    ret
