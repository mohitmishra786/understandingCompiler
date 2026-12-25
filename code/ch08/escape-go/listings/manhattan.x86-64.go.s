# Go 1.26.12, x86-64
# go build go/points.go
manhattan:
    mov     rcx, rax
    neg     rax
    mov     rdx, rbx
    neg     rbx
    cmp     rcx, rax
    cmovl   rcx, rax
    cmp     rdx, rbx
    cmovl   rdx, rbx
    lea     rax, [rcx+rdx]
    ret
