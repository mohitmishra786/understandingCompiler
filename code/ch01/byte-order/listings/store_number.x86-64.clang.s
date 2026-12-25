# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bytes.c
store_number:
    mov     dword ptr [rdi], 305419896
    ret
