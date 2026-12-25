# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/signed.c
seventh_by_hand:
    movsxd  rax, edi
    mov     ecx, 2454267027
    imul    rcx, rax
    sar     rcx, 34
    shr     eax, 31
    add     eax, ecx
    ret
