# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C llvm-args=-x86-asm-syntax=intel rust/growth.rs
growth_rs:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    test    rsi, rsi
    je      .LBB0_3
    xor     eax, eax
.LBB0_2:
    mulss   xmm0, dword ptr [rdi + 4*rax]
    inc     rax
    cmp     rsi, rax
    jne     .LBB0_2
.LBB0_3:
    ret
.LCPI0_0:
    .long   0x3f800000
