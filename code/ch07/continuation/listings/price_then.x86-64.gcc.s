# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/steps.c
price_then:
    mov     eax, edi
    mov     rdi, rsi
    lea     esi, [rax+1+rax*2]
    jmp     [QWORD PTR [rdi]]
