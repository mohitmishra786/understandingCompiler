# Go 1.26.12, x86-64
# go build go/count.go
commas:
    mov     QWORD PTR [rsp+8], rax
    xor     ecx, ecx
    xor     edx, edx
    jmp     .L2
.L1:
    movzx   esi, BYTE PTR [rax+rcx]
    inc     rcx
    cmp     sil, 44
    sete    sil
    movzx   esi, sil
    add     rdx, rsi
.L2:
    cmp     rbx, rcx
    jg      .L1
    mov     rax, rdx
    ret
