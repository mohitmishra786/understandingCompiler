# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/allowed.c
product:
    test    rsi, rsi
    jle     .LBB0_1
    mov     eax, esi
    and     eax, 7
    cmp     rsi, 8
    jae     .LBB0_8
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    xor     ecx, ecx
    jmp     .LBB0_5
.LBB0_1:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    ret
.LBB0_8:
    movabs  rcx, 9223372036854775800
    and     rsi, rcx
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    xor     ecx, ecx
.LBB0_9:
    mulss   xmm0, dword ptr [rdi + 4*rcx]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 4]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 8]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 12]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 16]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 20]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 24]
    mulss   xmm0, dword ptr [rdi + 4*rcx + 28]
    add     rcx, 8
    cmp     rsi, rcx
    jne     .LBB0_9
    test    rax, rax
    je      .LBB0_7
.LBB0_5:
    lea     rcx, [rdi + 4*rcx]
    xor     edx, edx
.LBB0_6:
    mulss   xmm0, dword ptr [rcx + 4*rdx]
    inc     rdx
    cmp     rax, rdx
    jne     .LBB0_6
.LBB0_7:
    ret
.LCPI0_0:
    .long   0x3f800000
