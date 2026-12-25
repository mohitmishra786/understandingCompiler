# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/total.c
total:
    test    esi, esi
    jle     .L4
    movsxd  r8, DWORD PTR every[rip]
    xor     eax, eax
    xor     edx, edx
.L3:
    movsxd  rcx, DWORD PTR [rdi+rax*4]
    add     rax, r8
    add     rdx, rcx
    cmp     esi, eax
    jg      .L3
    mov     rax, rdx
    ret
.L4:
    xor     edx, edx
    mov     rax, rdx
    ret
