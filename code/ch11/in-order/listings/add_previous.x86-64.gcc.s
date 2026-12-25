# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/order.c
add_previous:
    cmp     rsi, 1
    jle     .L1
    mov     edx, DWORD PTR [rdi]
    lea     rax, [rdi+4]
    lea     rcx, [rdi+rsi*4]
.L3:
    add     edx, DWORD PTR [rax]
    add     rax, 4
    mov     DWORD PTR [rax-4], edx
    cmp     rax, rcx
    jne     .L3
.L1:
    ret
