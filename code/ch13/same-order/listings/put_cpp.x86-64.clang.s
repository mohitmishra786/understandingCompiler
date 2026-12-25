# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/mail.cc
put_cpp:
    mov     dword ptr [rdi], edx
    mov     dword ptr [rsi], 1
    ret
