# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/scratch.c
distinct_heap:
    push    rbp
    mov     rbp, rsi
    mov     esi, 1
    push    rbx
    mov     rbx, rdi
    mov     edi, 256
    sub     rsp, 8
    call    calloc
    test    rax, rax
    je      .L8
    mov     rdi, rax
    test    rbp, rbp
    jle     .L5
    mov     rax, rbx
    lea     rcx, [rbx+rbp]
.L6:
    movzx   edx, BYTE PTR [rax]
    add     rax, 1
    mov     BYTE PTR [rdi+rdx], 1
    cmp     rax, rcx
    jne     .L6
.L5:
    mov     rax, rdi
    lea     rcx, [rdi+256]
    xor     ebx, ebx
.L7:
    movsx   edx, BYTE PTR [rax]
    add     rax, 1
    add     ebx, edx
    cmp     rcx, rax
    jne     .L7
    call    free
.L3:
    add     rsp, 8
    mov     eax, ebx
    pop     rbx
    pop     rbp
    ret
.L8:
    mov     ebx, -1
    jmp     .L3
