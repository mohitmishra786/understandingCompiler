# Go 1.26.12, x86-64
# go build go/range.go
ticket:
    lea     ecx, [rax-13]
    cmp     ecx, 6
    ja      .L1
    mov     eax, 500
    ret
.L1:
    mov     eax, 900
    ret
