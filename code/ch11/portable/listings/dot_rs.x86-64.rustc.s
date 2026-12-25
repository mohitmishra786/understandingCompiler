# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C llvm-args=-x86-asm-syntax=intel rust/dot.rs
dot_rs:
    xorps   xmm0, xmm0
    movaps  xmmword ptr [rsp - 24], xmm0
    movaps  xmmword ptr [rsp - 40], xmm0
    shr     rdx, 3
    je      .LBB1_5
    xor     eax, eax
.LBB1_2:
    xor     ecx, ecx
.LBB1_3:
    movups  xmm0, xmmword ptr [rdi + 4*rcx]
    movups  xmm1, xmmword ptr [rsi + 4*rcx]
    mulps   xmm1, xmm0
    movups  xmm0, xmmword ptr [rsp + 4*rcx - 40]
    addps   xmm0, xmm1
    movups  xmmword ptr [rsp + 4*rcx - 40], xmm0
    add     rcx, 4
    cmp     rcx, 8
    jne     .LBB1_3
    inc     rax
    add     rsi, 32
    add     rdi, 32
    cmp     rax, rdx
    jne     .LBB1_2
.LBB1_5:
    movss   xmm0, dword ptr [rip + .LCPI1_0]
    xor     eax, eax
.LBB1_6:
    addss   xmm0, dword ptr [rsp + 4*rax - 40]
    inc     rax
    cmp     rax, 8
    jne     .LBB1_6
    ret
.LCPI1_0:
    .long   0x80000000
