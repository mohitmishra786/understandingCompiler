# Go 1.26.12, x86-64
# go build go/point.go
lengthSquared:
    imul    rax, rax
    imul    rbx, rbx
    add     rax, rbx
    ret
