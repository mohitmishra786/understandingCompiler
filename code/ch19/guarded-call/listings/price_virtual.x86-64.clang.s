# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/guard.cc
price_virtual:
    mov     rax, qword ptr [rdi]
    jmp     qword ptr [rax]
