# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/search.c
find:
    xor     ecx, ecx
    jmp     .LBB1_1
.LBB1_5:
    mov     rsi, rax
    je      .LBB1_7
.LBB1_1:
    mov     r8, rsi
    sub     r8, rcx
    jbe     .LBB1_2
    shr     r8
    lea     rax, [r8 + rcx]
    cmp     dword ptr [rdi + 4*rax], edx
    jge     .LBB1_5
    lea     rcx, [r8 + rcx + 1]
    jne     .LBB1_1
.LBB1_7:
    ret
.LBB1_2:
    mov     rax, -1
    ret
