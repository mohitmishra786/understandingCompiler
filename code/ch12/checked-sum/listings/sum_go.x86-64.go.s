# Go 1.26.12, x86-64
# go build go/sum.go
sum:
    mov     QWORD PTR [rsp+8], rax
    xor     ecx, ecx
    xor     edx, edx
    jmp     .L2
.L1:
    add     edx, DWORD PTR [rax+rcx*4]
    inc     rcx
.L2:
    cmp     rbx, rcx
    jg      .L1
    mov     eax, edx
    ret
