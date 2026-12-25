# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/calc.c
add:
    mov     rax, rsi
    movzx   esi, BYTE PTR [rdi]
    add     rdi, 2
    add     rsi, rax
    movzx   eax, BYTE PTR [rdi-1]
    mov     rax, QWORD PTR steps[0+rax*8]
    jmp     rax
