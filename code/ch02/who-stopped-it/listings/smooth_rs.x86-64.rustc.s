# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/smooth.rs
smooth_rs:
    cmp     rsi, 2
    jb      .LBB2_6
    movss   xmm0, dword ptr [rdi]
    mov     ecx, 1
    je      .LBB2_5
    dec     rsi
    mov     rax, rsi
    and     rax, -2
    neg     rax
    movss   xmm1, dword ptr [rip + .LCPI2_0]
.LBB2_3:
    movss   xmm2, dword ptr [rdi + 4*rcx]
    mulss   xmm2, xmm1
    mulss   xmm0, xmm1
    addss   xmm0, xmm2
    movss   dword ptr [rdi + 4*rcx], xmm0
    movss   xmm2, dword ptr [rdi + 4*rcx + 4]
    mulss   xmm2, xmm1
    mulss   xmm0, xmm1
    addss   xmm0, xmm2
    movss   dword ptr [rdi + 4*rcx + 4], xmm0
    lea     rdx, [rax + rcx]
    add     rdx, 2
    add     rcx, 2
    cmp     rdx, 1
    jne     .LBB2_3
    test    sil, 1
    je      .LBB2_6
.LBB2_5:
    movss   xmm1, dword ptr [rip + .LCPI2_0]
    movss   xmm2, dword ptr [rdi + 4*rcx]
    mulss   xmm2, xmm1
    mulss   xmm0, xmm1
    addss   xmm0, xmm2
    movss   dword ptr [rdi + 4*rcx], xmm0
.LBB2_6:
    ret
.LCPI2_0:
    .long   0x3f000000
