# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C llvm-args=-x86-asm-syntax=intel rust/count.rs
commas_rs:
    test    rsi, rsi
    je      .LBB1_1
    cmp     rsi, 4
    jae     .LBB1_5
    xor     ecx, ecx
    xor     eax, eax
    jmp     .LBB1_4
.LBB1_1:
    xor     eax, eax
    ret
.LBB1_5:
    mov     rcx, rsi
    and     rcx, -4
    pxor    xmm0, xmm0
    xor     eax, eax
    movdqa  xmm1, xmmword ptr [rip + .LCPI1_0]
    movdqa  xmm3, xmmword ptr [rip + .LCPI1_1]
    pxor    xmm2, xmm2
.LBB1_6:
    movzx   edx, word ptr [rdi + rax]
    movd    xmm4, edx
    movzx   edx, word ptr [rdi + rax + 2]
    movd    xmm5, edx
    pcmpeqb xmm4, xmm1
    punpcklbw xmm4, xmm4
    punpcklwd xmm4, xmm4
    pshufd  xmm4, xmm4, 212
    pand    xmm4, xmm3
    paddq   xmm2, xmm4
    pcmpeqb xmm5, xmm1
    punpcklbw xmm5, xmm5
    punpcklwd xmm5, xmm5
    pshufd  xmm4, xmm5, 212
    pand    xmm4, xmm3
    paddq   xmm0, xmm4
    add     rax, 4
    cmp     rcx, rax
    jne     .LBB1_6
    paddq   xmm0, xmm2
    pshufd  xmm1, xmm0, 238
    paddq   xmm1, xmm0
    movq    rax, xmm1
    jmp     .LBB1_8
.LBB1_4:
    xor     edx, edx
    cmp     byte ptr [rdi + rcx], 44
    sete    dl
    add     rax, rdx
    inc     rcx
.LBB1_8:
    cmp     rsi, rcx
    jne     .LBB1_4
    ret
.LCPI1_0:
    .byte   44
    .byte   44
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
.LCPI1_1:
    .quad   1
    .quad   1
