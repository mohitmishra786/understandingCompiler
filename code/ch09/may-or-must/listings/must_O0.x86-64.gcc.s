# GCC 16.2.0, x86-64
# g++ -std=c++20 -O0 -S -masm=intel cpp/days.cc
must:
    push    rbp
    mov     rbp, rsp
    mov     DWORD PTR [rbp-4], 31
    mov     eax, 31
    pop     rbp
    ret
