# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/past.c
send_price:
    movnti  DWORD PTR [rdi], edx
    sfence
    mov     DWORD PTR [rsi], 1
    ret
