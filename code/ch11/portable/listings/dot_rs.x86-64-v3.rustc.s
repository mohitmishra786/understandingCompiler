# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C target-cpu=x86-64-v3 -C llvm-args=-x86-asm-syntax=intel \
#   rust/dot.rs
dot_rs:
    vxorps  xmm0, xmm0, xmm0
    vmovups ymmword ptr [rsp - 40], ymm0
    shr     rdx, 3
    je      .LBB1_4
    vmovups ymm0, ymmword ptr [rsp - 40]
    xor     eax, eax
.LBB1_2:
    vmovups ymm1, ymmword ptr [rdi + rax]
    vmulps  ymm1, ymm1, ymmword ptr [rsi + rax]
    vaddps  ymm0, ymm0, ymm1
    add     rax, 32
    dec     rdx
    jne     .LBB1_2
    vmovups ymmword ptr [rsp - 40], ymm0
.LBB1_4:
    vmovss  xmm0, dword ptr [rip + .LCPI1_0]
    xor     eax, eax
.LBB1_5:
    vaddss  xmm0, xmm0, dword ptr [rsp + 4*rax - 40]
    inc     rax
    cmp     rax, 8
    jne     .LBB1_5
    vzeroupper
    ret
.LCPI1_0:
    .long   0x80000000
