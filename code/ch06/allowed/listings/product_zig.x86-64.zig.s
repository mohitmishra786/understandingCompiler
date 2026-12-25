# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/allowed.zig
product_zig:
    test    rsi, rsi
    je      .L1
    mov     eax, esi
    and     eax, 7
    cmp     rsi, 8
    jae     .L2
    movss   xmm0, DWORD PTR [rip+.LCPI0_0]
    xor     ecx, ecx
    jmp     .L4
.L1:
    movss   xmm0, DWORD PTR [rip+.LCPI0_0]
    ret
.L2:
    and     rsi, -8
    movss   xmm0, DWORD PTR [rip+.LCPI0_0]
    xor     ecx, ecx
    cs      nop WORD PTR [rax+rax+0]
    nop     DWORD PTR [rax]
.L3:
    mulss   xmm0, DWORD PTR [rdi+rcx*4]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+4]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+8]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+12]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+16]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+20]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+24]
    mulss   xmm0, DWORD PTR [rdi+rcx*4+28]
    add     rcx, 8
    cmp     rsi, rcx
    jne     .L3
    test    rax, rax
    je      .L6
.L4:
    lea     rcx, [rdi+rcx*4]
    xor     edx, edx
    cs      nop WORD PTR [rax+rax+0]
    nop     DWORD PTR [rax]
.L5:
    mulss   xmm0, DWORD PTR [rcx+rdx*4]
    add     rdx, 1
    cmp     rax, rdx
    jne     .L5
.L6:
    ret
