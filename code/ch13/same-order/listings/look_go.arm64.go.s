// Go 1.26.12, arm64
// go build go/mail.go
look:
    nop
    ldar    w1, [x1]
    cbnz    w1, .L1
    mov     x0, #-1
    ret
.L1:
    ldar    w0, [x0]
    ret
