# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/calc.c
twice:
    push    rbp
    mov     rbp, rsp
    mov     rax, rdi
    mov     rcx, rsi
    movzx   edx, BYTE PTR [rax]
    movzx   edx, dl
    movsxd  rdx, edx
    mov     rdx, QWORD PTR steps[0+rdx*8]
    add     rcx, rcx
    add     rax, 1
    mov     rsi, rcx
    mov     rdi, rax
    pop     rbp
    jmp     rdx
