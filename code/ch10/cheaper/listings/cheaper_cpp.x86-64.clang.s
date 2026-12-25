# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/cheaper.cc
cheaper_cpp:
    mov     eax, edi
    cmp     esi, edi
    cmovl   eax, esi
    ret
