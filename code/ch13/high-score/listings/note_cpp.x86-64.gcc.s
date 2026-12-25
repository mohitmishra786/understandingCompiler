# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/score.cc
note_cpp:
    mov     eax, DWORD PTR [rdi]
.L3:
    cmp     esi, eax
    jle     .L1
    lock    cmpxchg DWORD PTR [rdi], esi
    jne     .L3
.L1:
    ret
