# Go 1.26.12, x86-64
# go build go/times.go
times45:
    lea     ecx, [rax+rax*4]
    lea     eax, [rcx+rcx*8]
    ret
