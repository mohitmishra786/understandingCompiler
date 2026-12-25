# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/old.cc
prime_old:
    movzx   eax, dil
    lea     rcx, [rip + _ZL6primes]
    movzx   eax, byte ptr [rax + rcx]
    ret
