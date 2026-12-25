# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
paid_twice:
    mov     eax, dword ptr [rdi]
    mov     dword ptr [rsi], 0
    add     eax, eax
    ret
