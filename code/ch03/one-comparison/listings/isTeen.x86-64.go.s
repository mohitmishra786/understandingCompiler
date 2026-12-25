# Go 1.26.12, x86-64
# go build go/range.go
isTeen:
    cmp     eax, 13
    jl      .L1
    cmp     eax, 19
    setle   cl
    jmp     .L2
.L1:
    xor     ecx, ecx
.L2:
    mov     eax, ecx
    ret
