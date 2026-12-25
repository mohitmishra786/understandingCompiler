# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/past.c
send_price:
    movnti  DWORD PTR [rdi], edx  # the price, past the cache
    sfence                        # wait until it has arrived
    mov     DWORD PTR [rsi], 1    # then the flag
    ret
