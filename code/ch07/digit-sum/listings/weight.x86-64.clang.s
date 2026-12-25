# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/digits.c
weight:
    test    esi, esi
    je      .LBB2_1
    push    rax
    movss   xmm0, dword ptr [rdi]
    movss   dword ptr [rsp + 4], xmm0
    add     rdi, 4
    dec     esi
    call    weight
    addss   xmm0, dword ptr [rsp + 4]
    add     rsp, 8
    ret
.LBB2_1:
    xorps   xmm0, xmm0
    ret
