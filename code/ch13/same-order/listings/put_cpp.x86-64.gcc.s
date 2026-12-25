# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/mail.cc
put_cpp:
    mov     DWORD PTR [rdi], edx
    mov     DWORD PTR [rsi], 1
    ret
