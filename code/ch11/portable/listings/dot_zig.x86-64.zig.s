# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/dot.zig
dot_zig:
    xorps   xmm1, xmm1
    xorps   xmm0, xmm0
    cmp     rdx, 8
    jb      .L2
    mov     eax, 8
    cs      nop WORD PTR [rax+rax+0]
    nop     DWORD PTR [rax+rax+0]
.L1:
    movups  xmm2, XMMWORD PTR [rdi+rax*4-32]
    movups  xmm3, XMMWORD PTR [rdi+rax*4-16]
    movups  xmm4, XMMWORD PTR [rsi+rax*4-32]
    mulps   xmm4, xmm2
    addps   xmm1, xmm4
    movups  xmm2, XMMWORD PTR [rsi+rax*4-16]
    mulps   xmm2, xmm3
    addps   xmm0, xmm2
    add     rax, 8
    cmp     rax, rdx
    jbe     .L1
.L2:
    movaps  xmm2, xmm1
    shufps  xmm2, xmm1, 85
    addss   xmm2, xmm1
    movaps  xmm3, xmm1
    unpckhpd xmm3, xmm1
    addss   xmm3, xmm2
    shufps  xmm1, xmm1, 255
    addss   xmm1, xmm3
    addss   xmm1, xmm0
    movaps  xmm2, xmm0
    shufps  xmm2, xmm0, 85
    addss   xmm2, xmm1
    movaps  xmm1, xmm0
    unpckhpd xmm1, xmm0
    addss   xmm1, xmm2
    shufps  xmm0, xmm0, 255
    addss   xmm0, xmm1
    ret
