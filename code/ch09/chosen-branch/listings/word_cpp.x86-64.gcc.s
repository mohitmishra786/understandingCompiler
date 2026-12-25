# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/bytes.cc
word_cpp:
    mov     eax, edi
    bswap   eax
    ret
