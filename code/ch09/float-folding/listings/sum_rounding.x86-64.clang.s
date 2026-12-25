# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -frounding-math -S -masm=intel c/floats.c
sum:
    movsd   xmm0, qword ptr [rip + .LCPI0_0]
    addsd   xmm0, qword ptr [rip + .LCPI0_1]
    ret
.LCPI0_0:
    .quad   0x3fb999999999999a
.LCPI0_1:
    .quad   0x3fc999999999999a
