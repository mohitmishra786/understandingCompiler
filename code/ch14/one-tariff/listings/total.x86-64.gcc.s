# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/tariff.cc
total:
    sub     rsp, 40
    mov     QWORD PTR [rsp+8], rbp
    test    edx, edx
    jle     .L10
    mov     edx, edx
    mov     QWORD PTR [rsp], rbx
    xor     ebp, ebp
    mov     rbx, rsi
    mov     QWORD PTR [rsp+16], r12
    mov     r12, rdi
    mov     QWORD PTR [rsp+24], r13
    lea     r13, [rsi+rdx*4]
    mov     QWORD PTR [rsp+32], r14
    mov     r14d, 110
    jmp     .L9
.L15:
    cmp     esi, 51
    mov     eax, 190
    cmovl   eax, r14d
    add     rbx, 4
    add     ebp, eax
    cmp     rbx, r13
    je      .L14
.L9:
    mov     rax, QWORD PTR [r12]
    mov     esi, DWORD PTR [rbx]
    mov     rax, QWORD PTR [rax]
    cmp     rax, OFFSET FLAT:_ZNK6letter5priceEi
    je      .L15
    mov     rdi, r12
    add     rbx, 4
    call    rax
    add     ebp, eax
    cmp     rbx, r13
    jne     .L9
.L14:
    mov     eax, ebp
    mov     rbx, QWORD PTR [rsp]
    mov     r12, QWORD PTR [rsp+16]
    mov     r13, QWORD PTR [rsp+24]
    mov     r14, QWORD PTR [rsp+32]
    mov     rbp, QWORD PTR [rsp+8]
    add     rsp, 40
    ret
.L10:
    xor     ebp, ebp
    mov     eax, ebp
    mov     rbp, QWORD PTR [rsp+8]
    add     rsp, 40
    ret
