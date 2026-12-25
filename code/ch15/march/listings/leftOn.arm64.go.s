// Go 1.26.12, arm64
// go build go/left_on.go
leftOn:
    bic     x1, x0, x1
    fmov    d0, x1
    cnt     v0.8b, v0.8b
    uaddlv  h0, v0.8b
    fmov    x0, d0
    ret
