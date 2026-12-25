# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/store.c
store_relaxed:
    mov     dword ptr [rdi], esi
    ret
