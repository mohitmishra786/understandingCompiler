# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -fno-unroll-loops -S \
#   -masm=intel c/add.c
add_four:
    mov     r8, rcx
    cmp     rcx, 3
    jle     .L11
    lea     rcx, [rcx-4]
    xor     eax, eax
    and     rcx, -4
    add     rcx, 4
.L8:
    movss   xmm0, DWORD PTR [rsi+rax*4]
    addss   xmm0, DWORD PTR [rdx+rax*4]
    movss   DWORD PTR [rdi+rax*4], xmm0
    movss   xmm0, DWORD PTR [rsi+4+rax*4]
    addss   xmm0, DWORD PTR [rdx+4+rax*4]
    movss   DWORD PTR [rdi+4+rax*4], xmm0
    movss   xmm0, DWORD PTR [rsi+8+rax*4]
    addss   xmm0, DWORD PTR [rdx+8+rax*4]
    movss   DWORD PTR [rdi+8+rax*4], xmm0
    movss   xmm0, DWORD PTR [rsi+12+rax*4]
    addss   xmm0, DWORD PTR [rdx+12+rax*4]
    movss   DWORD PTR [rdi+12+rax*4], xmm0
    add     rax, 4
    cmp     rcx, rax
    jne     .L8
.L7:
    cmp     r8, rcx
    jle     .L6
.L10:
    movss   xmm0, DWORD PTR [rsi+rcx*4]
    addss   xmm0, DWORD PTR [rdx+rcx*4]
    movss   DWORD PTR [rdi+rcx*4], xmm0
    add     rcx, 1
    cmp     r8, rcx
    jne     .L10
.L6:
    ret
.L11:
    xor     ecx, ecx
    jmp     .L7
