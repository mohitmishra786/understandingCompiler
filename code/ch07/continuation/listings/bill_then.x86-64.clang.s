# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/steps.c
bill_then:
    lea     eax, [rdi + 2*rdi]
    add     eax, esi
    inc     eax
    ret
