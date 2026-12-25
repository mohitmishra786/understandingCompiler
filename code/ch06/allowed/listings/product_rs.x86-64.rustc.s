# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/allowed.rs
product_rs:
    test    rsi, rsi
    je      .LBB0_1
    cmp     rsi, 8
    jae     .LBB0_5
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    xor     eax, eax
    jmp     .LBB0_4
.LBB0_1:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    ret
.LBB0_5:
    mov     rax, rsi
    and     rax, -8
    movaps  xmm0, xmmword ptr [rip + .LCPI0_1]
    xor     ecx, ecx
    movaps  xmm1, xmm0
.LBB0_6:
    movups  xmm2, xmmword ptr [rdi + 4*rcx]
    mulps   xmm1, xmm2
    movups  xmm2, xmmword ptr [rdi + 4*rcx + 16]
    mulps   xmm0, xmm2
    add     rcx, 8
    cmp     rax, rcx
    jne     .LBB0_6
    mulps   xmm0, xmm1
    movaps  xmm1, xmm0
    unpckhpd xmm1, xmm0
    mulps   xmm1, xmm0
    movaps  xmm0, xmm1
    shufps  xmm0, xmm1, 85
    mulss   xmm0, xmm1
    jmp     .LBB0_8
.LBB0_4:
    mulss   xmm0, dword ptr [rdi + 4*rax]
    inc     rax
.LBB0_8:
    cmp     rsi, rax
    jne     .LBB0_4
    ret
.LCPI0_0:
    .long   0x3f800000
.LCPI0_1:
    .long   0x3f800000
    .long   0x3f800000
    .long   0x3f800000
    .long   0x3f800000
