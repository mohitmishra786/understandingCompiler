# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -mno-red-zone -S -masm=intel c/leaf.c
pick_digit:
    sub     rsp, 24
    and     edi, 3
    movabs  rax, 4294967299
    movabs  rdx, 4294967300
    mov     QWORD PTR [rsp], rax
    mov     QWORD PTR [rsp+8], rdx
    mov     eax, DWORD PTR [rsp+rdi*4]
    add     rsp, 24
    ret
