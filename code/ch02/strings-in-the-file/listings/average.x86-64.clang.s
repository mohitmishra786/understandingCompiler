# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/state.c
average:
    addsd   xmm0, xmm1
    mulsd   xmm0, qword ptr [rip + .LCPI1_0]
    ret
.LCPI1_0:
    .quad   0x3fe0000000000000
