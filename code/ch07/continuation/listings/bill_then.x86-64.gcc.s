# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/steps.c
bill_then:
    lea     eax, [rdi+1+rdi*2]
    add     eax, esi
    ret
