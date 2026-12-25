# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/fare.cc
fare_cpp:
    lea     edi, [rdi + 4*rdi]
    shl     edi, 4
    add     edi, 120
    mov     eax, edi
    sar     eax, 3
    sub     edi, eax
    jmp     log_fare@PLT
