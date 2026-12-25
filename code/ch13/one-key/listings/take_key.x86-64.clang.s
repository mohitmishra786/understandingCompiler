# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/lock.c
take_key:
.LBB0_2:
    mov     eax, 1
    xchg    dword ptr [rdi], eax
    test    eax, eax
    je      .LBB0_3
.LBB0_1:
    mov     eax, dword ptr [rdi]
    test    eax, eax
    jne     .LBB0_1
    jmp     .LBB0_2
.LBB0_3:
    ret
