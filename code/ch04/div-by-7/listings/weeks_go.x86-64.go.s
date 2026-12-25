# Go 1.26.12, x86-64
# go build go/week.go
weeks:
    mov     eax, eax
    mov     rcx, rax
    shl     rcx, 32
    imul    rax, rax, 0x24924925
    add     rax, rcx
    rcr     rax, 1
    shr     rax, 34
    ret
