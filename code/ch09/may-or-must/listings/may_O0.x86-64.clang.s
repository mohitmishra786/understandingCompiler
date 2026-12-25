# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O0 -S -masm=intel cpp/days.cc
may:
    push    rbp
    mov     rbp, rsp
    mov     edi, 5
    call    _Z7days_ini
    pop     rbp
    ret
