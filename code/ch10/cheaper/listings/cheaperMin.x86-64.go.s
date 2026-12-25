# Go 1.26.12, x86-64
# go build go/cheaper.go
cheaperMin:
    cmp     ebx, eax
    cmovl   eax, ebx
    ret
