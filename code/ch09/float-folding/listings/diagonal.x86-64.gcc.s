# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/floats.c
diagonal:
    mulsd   xmm0, QWORD PTR .LC1[rip]
    ret
.LC1:
    .long   1719614413
    .long   1073127582
