# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/primes.c
prime_c:
    movzx   edi, dil
    movzx   eax, BYTE PTR prime[rdi]
    ret
