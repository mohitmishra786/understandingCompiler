# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/gate.c
gate:
    mov     ecx, edx
    test    rsi, rsi
    jle     .L1
    lea     rsi, [rdi+rsi*4]
.L4:
    mov     eax, DWORD PTR [rdi]
    cmp     eax, ecx
    jge     .L3
    test    eax, eax
    lea     edx, [rax+3]
    cmovs   eax, edx
    sar     eax, 2
    mov     DWORD PTR [rdi], eax
.L3:
    add     rdi, 4
    cmp     rdi, rsi
    jne     .L4
.L1:
    ret
