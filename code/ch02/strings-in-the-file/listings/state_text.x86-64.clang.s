# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/state.c
state_text:
    test    edi, edi
    lea     rcx, [rip + .L.str.1]
    lea     rax, [rip + .L.str]
    cmove   rax, rcx
    ret
