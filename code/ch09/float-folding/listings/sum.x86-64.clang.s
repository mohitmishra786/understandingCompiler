# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/floats.c
sum:
    movsd   xmm0, qword ptr [rip + .LCPI0_0]
    ret
.LCPI0_0:
    .quad   0x3fd3333333333334
