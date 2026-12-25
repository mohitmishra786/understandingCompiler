# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/key.c
key_of:
    test    rsi, rsi
    jle     .LBB0_1
    mov     edx, 1
    xor     ecx, ecx
    mov     eax, edx
.LBB0_4:
    movzx   r8d, byte ptr [rdi + rcx]
    shl     eax, 5
    sub     eax, edx
    add     eax, r8d
    cmp     r8d, 32
    cmove   eax, edx
    inc     rcx
    mov     edx, eax
    cmp     rsi, rcx
    jne     .LBB0_4
    ret
.LBB0_1:
    mov     eax, 1
    ret
