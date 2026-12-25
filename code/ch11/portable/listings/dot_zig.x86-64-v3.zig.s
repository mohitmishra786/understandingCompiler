# Zig 0.17.1, x86-64-v3
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=x86_64_v3 \
#   zig/dot.zig
dot_zig:
    vxorps  xmm0, xmm0, xmm0
    cmp     rdx, 8
    jb      .L2
    mov     eax, 8
    nop
.L1:
    vmovups ymm1, YMMWORD PTR [rdi+rax*4-32]
    vmulps  ymm1, ymm1, YMMWORD PTR [rsi+rax*4-32]
    vaddps  ymm0, ymm0, ymm1
    add     rax, 8
    cmp     rax, rdx
    jbe     .L1
.L2:
    vmovshdup xmm1, xmm0
    vaddss  xmm1, xmm0, xmm1
    vshufpd xmm2, xmm0, xmm0, 1
    vaddss  xmm1, xmm1, xmm2
    vshufps xmm2, xmm0, xmm0, 255
    vaddss  xmm1, xmm1, xmm2
    vextractf128 xmm0, ymm0, 1
    vaddss  xmm1, xmm1, xmm0
    vmovshdup xmm2, xmm0
    vaddss  xmm1, xmm1, xmm2
    vshufpd xmm2, xmm0, xmm0, 1
    vaddss  xmm1, xmm1, xmm2
    vshufps xmm0, xmm0, xmm0, 255
    vaddss  xmm0, xmm1, xmm0
    vzeroupper
    ret
