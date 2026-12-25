# Go 1.26.12, x86-64-v3
# GOAMD64=v3 go build go/left_on.go
leftOn:
    andn    rcx, rbx, rax
    xor     eax, eax
    popcnt  rax, rcx
    ret
