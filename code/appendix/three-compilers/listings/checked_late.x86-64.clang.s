# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
checked_late:
    mov     eax, dword ptr [rdi]
    ret
