# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel layout.c
grow:
    lea     rax, [rsi+rsi*2]
    lea     rax, [rdi+rax*8]
    add     WORD PTR [rax], 1
    add     DWORD PTR [rax+4], 1
    mov     QWORD PTR [rax+8], rdx
    ret
