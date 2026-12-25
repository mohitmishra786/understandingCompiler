# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/passes.rs
doubled_plus_one_rs:
    test    rdx, rdx
    je      .LBB0_3
    xor     eax, eax
    movss   xmm0, dword ptr [rip + .LCPI0_0]
.LBB0_2:
    movss   xmm1, dword ptr [rsi + 4*rax]
    addss   xmm1, xmm1
    addss   xmm1, xmm0
    movss   dword ptr [rdi + 4*rax], xmm1
    inc     rax
    cmp     rdx, rax
    jne     .LBB0_2
.LBB0_3:
    ret
.LCPI0_0:
    .long   0x3f800000
