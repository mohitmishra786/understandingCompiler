# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/past.c
send_price:
    movnti  dword ptr [rdi], edx
    sfence
    mov     dword ptr [rsi], 1
    ret
