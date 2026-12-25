# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/floats.c
sum:
    movsd   xmm0, QWORD PTR .LC0[rip]
    ret
.LC0:
    .long   858993460
    .long   1070805811
