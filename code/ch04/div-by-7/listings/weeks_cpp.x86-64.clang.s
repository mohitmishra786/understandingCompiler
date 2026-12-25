# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/week.cc
weeks_cpp:
    mov     eax, edi
    movabs  rcx, 2635249153617166336
    mul     rcx
    mov     rax, rdx
    ret
