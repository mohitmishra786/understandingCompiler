# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/slot.c
slot_safe:
    mov     edx, edi
    mov     ecx, 3435973837
    neg     edx
    cmovs   edx, edi
    mov     eax, edx
    imul    rax, rcx
    shr     rax, 35
    lea     ecx, [rax+rax*4]
    mov     eax, edx
    add     ecx, ecx
    sub     eax, ecx
    ret
