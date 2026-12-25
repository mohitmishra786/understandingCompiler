# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/state.c
average:
    addsd   xmm0, xmm1
    mulsd   xmm0, QWORD PTR .LC2[rip]
    ret
.LC2:
    .long   0
    .long   1071644672
