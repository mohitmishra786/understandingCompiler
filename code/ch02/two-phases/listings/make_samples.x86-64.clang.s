# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/phases.c
make_samples:
    test    rsi, rsi
    jle     .LBB0_6
    mov     eax, esi
    and     eax, 3
    cmp     rsi, 4
    jae     .LBB0_7
    xor     ecx, ecx
    jmp     .LBB0_4
.LBB0_7:
    movabs  rcx, 9223372036854775804
    and     rsi, rcx
    xor     ecx, ecx
.LBB0_8:
    imul    r8d, edx, 1664525
    add     r8d, 1013904223
    shr     r8d, 20
    mov     dword ptr [rdi + 4*rcx], r8d
    imul    r8d, edx, 389569705
    add     r8d, 1196435762
    shr     r8d, 20
    mov     dword ptr [rdi + 4*rcx + 4], r8d
    imul    r8d, edx, -1354167659
    add     r8d, -775096599
    shr     r8d, 20
    mov     dword ptr [rdi + 4*rcx + 8], r8d
    imul    edx, edx, 158984081
    add     edx, -1426500812
    mov     r8d, edx
    shr     r8d, 20
    mov     dword ptr [rdi + 4*rcx + 12], r8d
    add     rcx, 4
    cmp     rsi, rcx
    jne     .LBB0_8
    test    rax, rax
    je      .LBB0_6
.LBB0_4:
    lea     rcx, [rdi + 4*rcx]
    xor     esi, esi
.LBB0_5:
    imul    edx, edx, 1664525
    add     edx, 1013904223
    mov     edi, edx
    shr     edi, 20
    mov     dword ptr [rcx + 4*rsi], edi
    inc     rsi
    cmp     rax, rsi
    jne     .LBB0_5
.LBB0_6:
    ret
