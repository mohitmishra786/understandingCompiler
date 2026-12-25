# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/line.rs
line_end_rs:
    mov     rax, rsi
    and     rax, -16
    je      .LBB1_5
    xor     ecx, ecx
    movdqa  xmm0, xmmword ptr [rip + .LCPI1_0]
.LBB1_3:
    movdqu  xmm1, xmmword ptr [rdi + rcx]
    pcmpeqb xmm1, xmm0
    pmovmskb edx, xmm1
    test    edx, edx
    jne     .LBB1_4
    add     rcx, 16
    cmp     rax, rcx
    jne     .LBB1_3
.LBB1_5:
    movabs  rcx, 9223372036854775792
    and     rcx, rsi
    and     esi, 15
    je      .LBB1_6
    add     rdi, rcx
    xor     eax, eax
.LBB1_8:
    cmp     byte ptr [rdi + rax], 10
    je      .LBB1_11
    inc     rax
    cmp     rsi, rax
    jne     .LBB1_8
    mov     rax, rsi
.LBB1_11:
    add     rax, rcx
    ret
.LBB1_4:
    rep     bsf eax, edx
    add     rax, rcx
    ret
.LBB1_6:
    xor     eax, eax
    add     rax, rcx
    ret
.LCPI1_0:
    .zero   16, 10
