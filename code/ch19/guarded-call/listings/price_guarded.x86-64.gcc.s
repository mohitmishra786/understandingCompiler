# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/guard.cc
price_guarded:
    push    rbp
    xor     ecx, ecx
    mov     edx, OFFSET FLAT:_ZTI5Plain
    mov     rbp, rdi
    push    rbx
    mov     ebx, esi
    mov     esi, OFFSET FLAT:_ZTI6Tariff
    sub     rsp, 8
    call    __dynamic_cast
    test    rax, rax
    je      .L10
.L12:
    test    ebx, ebx
    lea     eax, [rbx+3]
    cmovns  eax, ebx
    sar     eax, 2
    add     eax, ebx
.L9:
    add     rsp, 8
    pop     rbx
    pop     rbp
    ret
.L10:
    mov     rax, QWORD PTR [rbp+0]
    mov     rax, QWORD PTR [rax]
    cmp     rax, OFFSET FLAT:_ZNK5Plain5priceEi
    je      .L12
    cmp     rax, OFFSET FLAT:_ZNK7Reduced5priceEi
    je      .L18
    add     rsp, 8
    mov     esi, ebx
    mov     rdi, rbp
    pop     rbx
    pop     rbp
    jmp     rax
.L18:
    mov     eax, ebx
    shr     eax, 31
    add     eax, ebx
    sar     eax
    jmp     .L9
