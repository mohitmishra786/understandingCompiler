# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/tariff.rs
total_dyn:
    push    rbp
    push    r15
    push    r14
    push    r13
    push    r12
    push    rbx
    push    rax
    test    rcx, rcx
    je      .LBB3_1
    mov     rbx, rcx
    mov     r14, rdx
    mov     r15, rdi
    mov     r13, qword ptr [rsi + 24]
    xor     r12d, r12d
    xor     ebp, ebp
.LBB3_3:
    mov     esi, dword ptr [r14 + 4*rbp]
    mov     rdi, r15
    call    r13
    add     r12d, eax
    inc     rbp
    cmp     rbx, rbp
    jne     .LBB3_3
    jmp     .LBB3_4
.LBB3_1:
    xor     r12d, r12d
.LBB3_4:
    mov     eax, r12d
    add     rsp, 8
    pop     rbx
    pop     r12
    pop     r13
    pop     r14
    pop     r15
    pop     rbp
    ret
