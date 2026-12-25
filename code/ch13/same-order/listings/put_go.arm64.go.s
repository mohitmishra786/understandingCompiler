// Go 1.26.12, arm64
// go build go/mail.go
put:
    nop
    stlr    w2, [x0]
    nop
    orr     x0, xzr, #1
    stlr    w0, [x1]
    ret
