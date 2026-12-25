# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/fare.cc
fare_cpp:
    lea     edi, [rdi+rdi*4]
    sal     edi, 4
    lea     eax, [rdi+127]
    add     edi, 120
    cmovns  eax, edi
    sar     eax, 3
    sub     edi, eax
    jmp     log_fare
