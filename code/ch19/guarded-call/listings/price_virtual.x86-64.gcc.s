# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/guard.cc
price_virtual:
    mov     rax, QWORD PTR [rdi]
    mov     rax, QWORD PTR [rax]
    cmp     rax, OFFSET FLAT:_ZNK7Reduced5priceEi
    je      .L8
    cmp     rax, OFFSET FLAT:_ZNK5Plain5priceEi
    jne     .L7
    test    esi, esi
    lea     eax, [rsi+3]
    cmovns  eax, esi
    sar     eax, 2
    add     eax, esi
    ret
.L7:
    jmp     rax
.L8:
    mov     eax, esi
    shr     eax, 31
    add     eax, esi
    sar     eax
    ret
