# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -frounding-math -S -masm=intel c/floats.c
sum:
    movsd   xmm0, QWORD PTR .LC1[rip]
    addsd   xmm0, QWORD PTR .LC0[rip]
    ret
.LC0:
    .long   -1717986918
    .long   1069128089
.LC1:
    .long   -1717986918
    .long   1070176665
