# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -fno-if-conversion \
#   -fno-if-conversion2 -fno-tree-loop-if-convert -S -masm=intel \
#   c/freight.c
freight:
    mov     rax, rsi
    mov     esi, edx
    test    rax, rax
    jle     .L6
    lea     r8, [rdi+rax*4]
    xor     ecx, ecx
    jmp     .L5
.L9:
    lea     rax, [rdx+rdx*2]
    add     rdi, 4
    add     rcx, rax
    cmp     rdi, r8
    je      .L1
.L5:
    movsxd  rdx, DWORD PTR [rdi]
    cmp     edx, esi
    jg      .L9
    add     rdi, 4
    add     rcx, rdx
    cmp     rdi, r8
    jne     .L5
.L1:
    mov     rax, rcx
    ret
.L6:
    xor     ecx, ecx
    mov     rax, rcx
    ret
