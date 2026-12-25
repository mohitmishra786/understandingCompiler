# Go 1.26.12, x86-64
# go build go/ticket.go
nextTicket:
    nop
    mov     eax, 1
    lea     rcx, [rip+main.lastTicket]
    lock    xadd DWORD PTR [rcx], eax
    inc     eax
    ret
