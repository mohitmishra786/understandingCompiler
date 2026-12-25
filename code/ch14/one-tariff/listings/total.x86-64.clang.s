# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/tariff.cc
total:
    push    r15
    push    r14
    push    r13
    push    r12
    push    rbx
    test    edx, edx
    jle     .LBB0_1
    mov     rbx, rsi
    mov     r14, rdi
    mov     r12d, edx
    xor     r15d, r15d
    xor     r13d, r13d
.LBB0_4:
    mov     esi, dword ptr [rbx + 4*r13]
    mov     rax, qword ptr [r14]
    mov     rdi, r14
    call    qword ptr [rax]
    add     r15d, eax
    inc     r13
    cmp     r12, r13
    jne     .LBB0_4
    jmp     .LBB0_2
.LBB0_1:
    xor     r15d, r15d
.LBB0_2:
    mov     eax, r15d
    pop     rbx
    pop     r12
    pop     r13
    pop     r14
    pop     r15
    ret
