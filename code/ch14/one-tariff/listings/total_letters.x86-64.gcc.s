# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/tariff.cc
total_letters:
    test    edx, edx
    jle     .L20
    mov     edx, edx
    xor     eax, eax
    mov     ecx, 110
    lea     rdi, [rsi+rdx*4]
.L19:
    cmp     DWORD PTR [rsi], 50
    mov     edx, 190
    cmovle  edx, ecx
    add     rsi, 4
    add     eax, edx
    cmp     rdi, rsi
    jne     .L19
    ret
.L20:
    xor     eax, eax
    ret
