# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/days.cc
cannot:
    cmp     edi, 2
    je      .L6
    test    edi, edi
    lea     eax, [rdi+7]
    cmovns  eax, edi
    sar     eax, 3
    add     eax, edi
    mov     edx, eax
    shr     edx, 31
    add     eax, edx
    and     eax, 1
    sub     eax, edx
    add     eax, 30
    ret
.L6:
    mov     eax, 28
    ret
