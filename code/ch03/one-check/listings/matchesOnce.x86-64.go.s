# Go 1.26.12, x86-64
# go build go/matches.go
matchesOnce:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rsp+16], rax
    mov     QWORD PTR [rsp+40], rdi
    cmp     r8, rbx
    jb      .L3
    xor     ecx, ecx
    xor     edx, edx
    jmp     .L2
.L1:
    mov     esi, DWORD PTR [rax+rcx*4]
    mov     r8d, DWORD PTR [rdi+rcx*4]
    inc     rcx
    cmp     r8d, esi
    sete    sil
    movzx   esi, sil
    add     rdx, rsi
.L2:
    cmp     rbx, rcx
    jg      .L1
    mov     rax, rdx
    pop     rbp
    ret
.L3:
    nop     DWORD PTR [rax+rax+0]
    call    runtime.panicBounds
