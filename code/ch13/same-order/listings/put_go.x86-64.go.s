# Go 1.26.12, x86-64
# go build go/mail.go
put:
    nop
    xchg    DWORD PTR [rax], ecx
    nop
    mov     eax, 1
    xchg    DWORD PTR [rbx], eax
    ret
