# Go 1.26.12, x86-64
# go build go/mail.go
look:
    nop
    mov     ecx, DWORD PTR [rbx]
    test    ecx, ecx
    jne     .L1
    mov     eax, -1
    ret
.L1:
    mov     eax, DWORD PTR [rax]
    ret
