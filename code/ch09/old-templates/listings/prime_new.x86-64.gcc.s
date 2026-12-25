# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/new.cc
prime_new:
    movzx   edi, dil
    movzx   eax, BYTE PTR _ZL6primes[rdi]
    ret
