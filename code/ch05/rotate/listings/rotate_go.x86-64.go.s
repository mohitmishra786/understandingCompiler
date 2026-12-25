# Go 1.26.12, x86-64
# go build go/rotate.go
rotate:
    mov     rcx, rbx
    rol     eax, cl
    ret
