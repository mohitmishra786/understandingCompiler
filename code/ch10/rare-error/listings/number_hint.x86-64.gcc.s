# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/digits.c
number_hint:
    movzx   eax, BYTE PTR [rdi]
    xor     edx, edx
    test    al, al
    jne     .L11
    jmp     .L8
.L10:
    movsx   rax, al
    lea     rdx, [rdx+rdx*4]
    add     rdi, 1
    lea     rdx, [rax+rdx*2]
    movzx   eax, BYTE PTR [rdi]
    test    al, al
    je      .L8
.L11:
    sub     eax, 48
    cmp     al, 9
    jbe     .L10
    jmp     refuse
.L8:
    mov     rax, rdx
    ret
