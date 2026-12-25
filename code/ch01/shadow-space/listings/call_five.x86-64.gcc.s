# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/calls.c
call_five:
    sub     rsp, 8
    mov     r8d, 5
    mov     ecx, 4
    mov     edx, 3
    mov     esi, 2
    call    five
    add     rsp, 8
    add     eax, 1
    ret
