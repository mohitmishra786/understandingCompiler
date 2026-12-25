# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clamp.c
clamp_with_bits:
    test    edi, edi
    setns   al
    neg     al
    cmp     edi, 256
    movzx   eax, al
    cmovb   eax, edi
    ret
