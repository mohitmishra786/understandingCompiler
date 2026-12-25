# Go 1.26.12, x86-64
# go build go/zeros.go
countZeros:
    mov     QWORD PTR [rsp+8], rax
    xor     ecx, ecx
    xor     edx, edx
    jmp     .L2
.L1:
    mov     esi, DWORD PTR [rax+rcx*4]
    inc     rcx
    test    esi, esi
    sete    sil
    movzx   esi, sil
    add     rdx, rsi
    xchg    ax, ax
.L2:
    cmp     rbx, rcx
    jg      .L1
    mov     rax, rdx
    ret
