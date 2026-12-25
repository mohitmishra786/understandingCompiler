# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/parity.c
parity_by_table:
    movzx   eax, di
    shr     edi, 16
    xor     eax, edi
    mov     rcx, qword ptr [rip + parity_table@GOTPCREL]
    movzx   eax, byte ptr [rcx + rax]
    ret
