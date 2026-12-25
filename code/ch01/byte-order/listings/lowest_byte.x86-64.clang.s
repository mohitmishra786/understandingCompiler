# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bytes.c
lowest_byte:
    movzx   eax, byte ptr [rdi]
    ret
