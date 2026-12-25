# Go 1.26.12, x86-64-v3
# GOAMD64=v3 go build go/change.go
change:
    mulsd   xmm0, xmm1
    subsd   xmm2, xmm0
    movups  xmm0, xmm2
    ret
