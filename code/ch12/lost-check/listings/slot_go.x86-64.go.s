# Go 1.26.12, x86-64
# go build go/slot.go
slot:
    mov     ecx, eax
    neg     ecx
    test    eax, eax
    cmovl   eax, ecx
    test    eax, eax
    mov     ecx, 0
    cmovl   eax, ecx
    movsxd  rcx, eax
    mov     edx, 0xcccccccd
    imul    rcx, rdx
    shr     rcx, 35
    add     ecx, ecx
    lea     ecx, [rcx+rcx*4]
    sub     eax, ecx
    ret
