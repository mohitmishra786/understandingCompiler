# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/kept.cc
hidden_cpp:
    mov     r8d, edi
    test    edi, edi
    jle     .L1
    xor     edi, edi
    mov     esi, 3435973837
.L5:
    mov     eax, 271828
    mov     ecx, 1
    cmp     eax, 9
    jbe     .L3
.L4:
    mov     eax, eax
    add     ecx, 1
    mov     rdx, rax
    imul    rax, rsi
    shr     rax, 35
    cmp     edx, 99
    ja      .L4
.L3:
    add     edi, 1
    cmp     r8d, edi
    jne     .L5
.L1:
    ret
