# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/split.c
mixed:
    cmp     rcx, 2
    jl      .LBB1_6
    mov     eax, dword ptr [rsi]
    mov     r8d, 1
    je      .LBB1_5
    dec     rcx
    mov     r9, rcx
    and     r9, -2
    neg     r9
.LBB1_3:
    mov     r10d, dword ptr [rdx + 4*r8]
    add     r10d, 7
    mov     dword ptr [rdi + 4*r8], r10d
    lea     r10d, [rax + 2*rax]
    inc     r10d
    mov     dword ptr [rsi + 4*r8], r10d
    mov     r10d, dword ptr [rdx + 4*r8 + 4]
    add     r10d, 7
    mov     dword ptr [rdi + 4*r8 + 4], r10d
    lea     eax, [rax + 8*rax]
    add     eax, 4
    mov     dword ptr [rsi + 4*r8 + 4], eax
    lea     r10, [r9 + r8]
    add     r10, 2
    add     r8, 2
    cmp     r10, 1
    jne     .LBB1_3
    test    cl, 1
    je      .LBB1_6
.LBB1_5:
    mov     ecx, dword ptr [rdx + 4*r8]
    add     ecx, 7
    mov     dword ptr [rdi + 4*r8], ecx
    lea     eax, [rax + 2*rax]
    inc     eax
    mov     dword ptr [rsi + 4*r8], eax
.LBB1_6:
    ret
