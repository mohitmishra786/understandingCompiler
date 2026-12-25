# GCC 16.2.0, x86-64
# g++ -std=c++20 -O2 -S -masm=intel cpp/digits.cc
number_cpp:
    movzx   eax, BYTE PTR [rdi]
    xor     edx, edx
    test    al, al
    jne     .L4
    jmp     .L1
.L3:
    movsx   rax, al
    lea     rdx, [rdx+rdx*4]
    add     rdi, 1
    lea     rdx, [rax+rdx*2]
    movzx   eax, BYTE PTR [rdi]
    test    al, al
    je      .L1
.L4:
    sub     eax, 48
    cmp     al, 9
    jbe     .L3
    jmp     refuse
.L1:
    mov     rax, rdx
    ret
