# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/steps.c
price_then:
    mov     rax, rsi
    lea     esi, [rdi + 2*rdi]
    inc     esi
    mov     rdi, rax
    jmp     qword ptr [rax]
