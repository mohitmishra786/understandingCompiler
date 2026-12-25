# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/digits.cc
number_cpp:
    movzx   ecx, byte ptr [rdi]
    xor     eax, eax
    jmp     .LBB0_1
.LBB0_2:
    lea     edx, [rcx - 58]
    cmp     dl, -11
    jbe     refuse@PLT
    lea     rax, [rax + 4*rax]
    add     cl, -48
    movzx   ecx, cl
    lea     rax, [rcx + 2*rax]
    movzx   ecx, byte ptr [rdi + 1]
    inc     rdi
.LBB0_1:
    test    cl, cl
    jne     .LBB0_2
    ret
