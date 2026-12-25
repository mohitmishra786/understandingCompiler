# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/change.c
change:
    vfnmadd213sd xmm0, xmm1, xmm2
    ret
