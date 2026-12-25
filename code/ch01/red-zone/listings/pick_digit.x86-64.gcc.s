# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/leaf.c
pick_digit:
    movabs  rax, 4294967299
    and     edi, 3
    movabs  rdx, 4294967300
    mov     QWORD PTR [rsp-24], rax
    mov     QWORD PTR [rsp-16], rdx
    mov     eax, DWORD PTR [rsp-24+rdi*4]
    ret
