# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/dot.zig
dot_zig:
    test    rdx, rdx
    je      .L1
    mov     eax, edx
    and     eax, 3
    cmp     rdx, 4
    jae     .L2
    xorps   xmm0, xmm0
    xor     ecx, ecx
    jmp     .L4
.L1:
    xorps   xmm0, xmm0
    ret
.L2:
    and     rdx, -4
    xorps   xmm0, xmm0
    xor     ecx, ecx
    cs      nop WORD PTR [rax+rax+0]
    xchg    ax, ax
.L3:
    movss   xmm1, DWORD PTR [rdi+rcx*4]
    movss   xmm2, DWORD PTR [rdi+rcx*4+4]
    mulss   xmm1, DWORD PTR [rsi+rcx*4]
    mulss   xmm2, DWORD PTR [rsi+rcx*4+4]
    addss   xmm1, xmm0
    movss   xmm3, DWORD PTR [rdi+rcx*4+8]
    mulss   xmm3, DWORD PTR [rsi+rcx*4+8]
    addss   xmm2, xmm1
    movss   xmm0, DWORD PTR [rdi+rcx*4+12]
    mulss   xmm0, DWORD PTR [rsi+rcx*4+12]
    addss   xmm3, xmm2
    addss   xmm0, xmm3
    add     rcx, 4
    cmp     rdx, rcx
    jne     .L3
    test    rax, rax
    je      .L6
.L4:
    lea     rdx, [rsi+rcx*4]
    lea     rcx, [rdi+rcx*4]
    xor     esi, esi
    cs      nop WORD PTR [rax+rax+0]
.L5:
    movss   xmm1, DWORD PTR [rcx+rsi*4]
    mulss   xmm1, DWORD PTR [rdx+rsi*4]
    addss   xmm0, xmm1
    add     rsi, 1
    cmp     rax, rsi
    jne     .L5
.L6:
    ret
