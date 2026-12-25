# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/light.c
seconds:
    xor     eax, eax
    cmp     edi, 3
    ja      .LBB0_2
    mov     eax, edi
    lea     rcx, [rip + .Lswitch.table.seconds]
    movzx   eax, byte ptr [rax + rcx]
.LBB0_2:
    ret
