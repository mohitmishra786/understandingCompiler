# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/by_hand.c
area_step:
    mov     ecx, dword ptr [rdi]
    cmp     ecx, 1
    je      .LBB0_4
    mov     al, 1
    test    ecx, ecx
    jne     .LBB0_7
    cmp     byte ptr [rsi], 1
    jne     .LBB0_9
    mov     byte ptr [rsi], 0
    mov     eax, dword ptr [rsi + 4]
    mov     dword ptr [rdi + 4], eax
    mov     ecx, 1
    xor     eax, eax
    jmp     .LBB0_6
.LBB0_4:
    cmp     byte ptr [rsi], 1
    jne     .LBB0_9
    mov     byte ptr [rsi], 0
    mov     eax, dword ptr [rsi + 4]
    mov     dword ptr [rdi + 8], eax
    imul    eax, dword ptr [rdi + 4]
    mov     dword ptr [rdi + 12], eax
    mov     al, 1
    mov     ecx, 2
.LBB0_6:
    mov     dword ptr [rdi], ecx
.LBB0_7:
    ret
.LBB0_9:
    xor     eax, eax
    ret
