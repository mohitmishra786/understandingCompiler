# Go 1.26.12, x86-64
# go build go/five.go
fitsFive:
    imul    ecx, eax, 0xcccccccd
    cmp     ecx, 0x33333333
    setbe   al
    ret
