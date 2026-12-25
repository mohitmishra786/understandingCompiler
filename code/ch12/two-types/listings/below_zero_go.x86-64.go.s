# Go 1.26.12, x86-64
# go build go/sign.go
belowZero:
    nop
    movd    ecx, xmm0
    bt      ecx, 31
    setb    al
    ret
