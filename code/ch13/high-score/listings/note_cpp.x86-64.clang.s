# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/score.cc
note_cpp:
    mov     eax, dword ptr [rdi]
.LBB0_1:
    cmp     eax, esi
    jge     .LBB0_3
    lock    cmpxchg dword ptr [rdi], esi
    jne     .LBB0_1
.LBB0_3:
    ret
