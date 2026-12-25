# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C llvm-args=-x86-asm-syntax=intel rust/mix.rs
mix_rs:
    test    rcx, rcx
    je      .LBB1_13
    cmp     rcx, 8
    jae     .LBB1_4
    xor     eax, eax
    jmp     .LBB1_3
.LBB1_4:
    cmp     rcx, 32
    jae     .LBB1_6
    xor     eax, eax
    jmp     .LBB1_10
.LBB1_6:
    mov     rax, rcx
    and     rax, -32
    xor     r8d, r8d
.LBB1_7:
    movdqu  xmm0, xmmword ptr [rsi + r8]
    movdqu  xmm1, xmmword ptr [rsi + r8 + 16]
    movdqu  xmm2, xmmword ptr [rdx + r8]
    pavgb   xmm2, xmm0
    movdqu  xmm0, xmmword ptr [rdx + r8 + 16]
    pavgb   xmm0, xmm1
    movdqu  xmmword ptr [rdi + r8], xmm2
    movdqu  xmmword ptr [rdi + r8 + 16], xmm0
    add     r8, 32
    cmp     rax, r8
    jne     .LBB1_7
    cmp     rcx, rax
    je      .LBB1_13
    test    cl, 24
    je      .LBB1_3
.LBB1_10:
    mov     r8, rax
    mov     rax, rcx
    and     rax, -8
.LBB1_11:
    movq    xmm0, qword ptr [rsi + r8]
    movq    xmm1, qword ptr [rdx + r8]
    pavgb   xmm1, xmm0
    movq    qword ptr [rdi + r8], xmm1
    add     r8, 8
    cmp     rax, r8
    jne     .LBB1_11
    jmp     .LBB1_12
.LBB1_3:
    movzx   r8d, byte ptr [rsi + rax]
    movzx   r9d, byte ptr [rdx + rax]
    add     r8d, r9d
    inc     r8d
    shr     r8d
    mov     byte ptr [rdi + rax], r8b
    inc     rax
.LBB1_12:
    cmp     rcx, rax
    jne     .LBB1_3
.LBB1_13:
    ret
