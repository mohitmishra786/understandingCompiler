# Clang 23.1.8, x86-64
# clang -std=c17 -O0 -S -masm=intel c/calc.c
twice:
    push    rbp
    mov     rbp, rsp
    mov     qword ptr [rbp - 8], rdi
    mov     qword ptr [rbp - 16], rsi
    mov     rdi, qword ptr [rbp - 8]
    movzx   eax, byte ptr [rdi]
    mov     ecx, eax
    lea     rax, [rip + steps]
    mov     rax, qword ptr [rax + 8*rcx]
    inc     rdi
    mov     rsi, qword ptr [rbp - 16]
    add     rsi, rsi
    pop     rbp
    jmp     rax
