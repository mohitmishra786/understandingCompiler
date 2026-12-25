# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O0 -S -masm=intel cpp/days.cc
must:
    push    rbp
    mov     rbp, rsp
    mov     dword ptr [rbp - 4], 31
    mov     eax, 31
    pop     rbp
    ret
