# Go 1.26.12, x86-64
# go build go/next.go
nextPower:
    lea     edx, [rax-1]
    lea     rdx, [rdx+rdx]
    lea     rdx, [rdx+1]
    bsr     rcx, rdx
    mov     eax, 1
    shl     eax, cl
    cmp     rcx, 32
    sbb     edx, edx
    and     eax, edx
    ret
