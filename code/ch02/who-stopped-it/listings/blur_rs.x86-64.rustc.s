# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/smooth.rs
blur_rs:
    xor     eax, eax
    sub     rdx, 1
    cmovae  rax, rdx
    setbe   cl
    cmp     rax, rdx
    cmovae  rax, rdx
    test    rax, rax
    sete    dl
    or      dl, cl
    jne     .LBB1_8
    mov     rcx, -4
    sub     rcx, rdi
    shr     rcx, 2
    lea     rdx, [rax - 1]
    cmp     rcx, rdx
    cmovb   rdx, rcx
    cmp     rdx, 8
    jae     .LBB1_3
    xor     edx, edx
    jmp     .LBB1_5
.LBB1_3:
    inc     rdx
    mov     r8d, edx
    and     r8d, 7
    mov     r9d, 8
    cmovne  r9, r8
    sub     rdx, r9
    xor     r8d, r8d
    movaps  xmm0, xmmword ptr [rip + .LCPI1_0]
.LBB1_4:
    movups  xmm1, xmmword ptr [rsi + 4*r8]
    movups  xmm2, xmmword ptr [rsi + 4*r8 + 4]
    movups  xmm3, xmmword ptr [rsi + 4*r8 + 16]
    movups  xmm4, xmmword ptr [rsi + 4*r8 + 20]
    mulps   xmm2, xmm0
    mulps   xmm4, xmm0
    mulps   xmm1, xmm0
    addps   xmm1, xmm2
    mulps   xmm3, xmm0
    addps   xmm3, xmm4
    movups  xmmword ptr [rdi + 4*r8 + 4], xmm1
    movups  xmmword ptr [rdi + 4*r8 + 20], xmm3
    add     r8, 8
    cmp     rdx, r8
    jne     .LBB1_4
.LBB1_5:
    movaps  xmm0, xmmword ptr [rip + .LCPI1_1]
.LBB1_6:
    cmp     rcx, rdx
    je      .LBB1_8
    movsd   xmm1, qword ptr [rsi + 4*rdx]
    mulps   xmm1, xmm0
    movaps  xmm2, xmm1
    shufps  xmm2, xmm1, 85
    addss   xmm2, xmm1
    movss   dword ptr [rdi + 4*rdx + 4], xmm2
    inc     rdx
    cmp     rax, rdx
    jne     .LBB1_6
.LBB1_8:
    ret
.LCPI1_0:
    .long   0x3f000000
    .long   0x3f000000
    .long   0x3f000000
    .long   0x3f000000
.LCPI1_1:
    .long   0x3f000000
    .long   0x3f000000
    .zero   4
    .zero   4
