# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/days.cc
cannot:
    mov     eax, 28
    cmp     edi, 2
    je      .LBB2_2
    lea     eax, [rdi + 7]
    test    edi, edi
    cmovns  eax, edi
    sar     eax, 3
    add     eax, edi
    mov     ecx, eax
    shr     ecx, 31
    add     ecx, eax
    and     ecx, -2
    sub     eax, ecx
    add     eax, 30
.LBB2_2:
    ret
