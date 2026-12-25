# Go 1.26.12, x86-64
# go build go/cheaper.go
cheaper:
    cmp     ebx, eax
    jle     .L1
    ret
.L1:
    mov     eax, ebx
    ret
