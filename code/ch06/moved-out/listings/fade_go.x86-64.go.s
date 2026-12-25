# Go 1.26.12, x86-64
# go build go/fade.go
fade:
    mov     QWORD PTR [rsp+8], rax
    xor     ecx, ecx
    jmp     .L2
.L1:
    mov     edx, DWORD PTR [rax+rcx*4]
    lea     esi, [rdi+2]
    imul    esi, edi
    inc     esi
    imul    esi, edx
    mov     DWORD PTR [rax+rcx*4], esi
    inc     rcx
    nop     DWORD PTR [rax]
.L2:
    cmp     rbx, rcx
    jg      .L1
    ret
