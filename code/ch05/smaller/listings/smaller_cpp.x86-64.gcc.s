# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/smaller.cc
smaller_cpp:
    cmp     esi, edi
    mov     eax, edi
    cmovle  eax, esi
    ret
