# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/scratch.c
distinct_heap:
    push    r14
    push    rbx
    push    rax
    mov     rbx, rsi
    mov     r14, rdi
    mov     edi, 256
    mov     esi, 1
    call    calloc@PLT
    test    rax, rax
    je      .LBB1_1
    test    rbx, rbx
    jle     .LBB1_5
    xor     ecx, ecx
.LBB1_4:
    movzx   edx, byte ptr [r14 + rcx]
    mov     byte ptr [rax + rdx], 1
    inc     rcx
    cmp     rbx, rcx
    jne     .LBB1_4
.LBB1_5:
    xor     ebx, ebx
    xor     ecx, ecx
.LBB1_6:
    movsx   edx, byte ptr [rax + rcx]
    add     ebx, edx
    inc     rcx
    cmp     rcx, 256
    jne     .LBB1_6
    mov     rdi, rax
    call    free@PLT
    jmp     .LBB1_8
.LBB1_1:
    mov     ebx, -1
.LBB1_8:
    mov     eax, ebx
    add     rsp, 8
    pop     rbx
    pop     r14
    ret
