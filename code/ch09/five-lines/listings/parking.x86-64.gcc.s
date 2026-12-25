# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parking.c
parking:
    lea     eax, [-60+rdi*4]
    ret
