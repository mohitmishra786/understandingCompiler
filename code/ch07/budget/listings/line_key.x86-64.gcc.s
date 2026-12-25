# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/budget.c
line_key:
    mov     r8, rsi
    mov     edx, DWORD PTR [rdi+8]
    mov     esi, DWORD PTR [rdi+4]
    mov     edi, DWORD PTR [rdi]
    call    point_key
    mov     edx, DWORD PTR [r8+8]
    mov     esi, DWORD PTR [r8+4]
    mov     edi, DWORD PTR [r8]
    mov     r9d, eax
    call    point_key
    shr     eax
    xor     eax, r9d
    ret
