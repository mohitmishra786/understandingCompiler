# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/slot.c
slot_safe:
    mov     eax, edi
    neg     eax
    cmovs   eax, edi
    mov     ecx, 3435973837
    imul    rcx, rax
    shr     rcx, 35
    add     ecx, ecx
    lea     ecx, [rcx + 4*rcx]
    sub     eax, ecx
    ret
