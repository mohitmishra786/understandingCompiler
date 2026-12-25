# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/digits.c
number_hint:
    movzx   ecx, byte ptr [rdi]
    xor     eax, eax
    jmp     .LBB1_1
.LBB1_2:
    lea     edx, [rcx - 58]
    cmp     dl, -11
    jbe     refuse@PLT
    lea     rax, [rax + 4*rax]
    movzx   ecx, cl
    lea     rax, [rcx + 2*rax]
    add     rax, -48
    movzx   ecx, byte ptr [rdi + 1]
    inc     rdi
.LBB1_1:
    test    cl, cl
    jne     .LBB1_2
    ret
