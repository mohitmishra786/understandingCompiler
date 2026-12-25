# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C llvm-args=-x86-asm-syntax=intel rust/dot.rs
dot_rs:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    test    rdx, rdx
    je      .LBB0_3
    xor     eax, eax
.LBB0_2:
    movss   xmm1, dword ptr [rdi + 4*rax]
    mulss   xmm1, dword ptr [rsi + 4*rax]
    inc     rax
    addss   xmm0, xmm1
    cmp     rdx, rax
    jne     .LBB0_2
.LBB0_3:
    ret
.LCPI0_0:
    .long   0x80000000
