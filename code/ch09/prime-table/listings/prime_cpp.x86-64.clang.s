# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/primes.cc
prime_cpp:
    mov     eax, edi
    lea     rcx, [rip + _ZL6primes]
    movzx   eax, byte ptr [rax + rcx]
    ret
