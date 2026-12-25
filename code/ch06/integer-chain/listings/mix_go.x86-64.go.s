# Go 1.26.12, x86-64
# go build go/keys.go
mix:
    mov     QWORD PTR [rsp+8], rax
    xor     ecx, ecx
    mov     edx, 1
    jmp     .L2
.L1:
    mov     esi, DWORD PTR [rax+rcx*4]
    or      esi, 1
    imul    edx, esi
    inc     rcx
.L2:
    cmp     rbx, rcx
    jg      .L1
    mov     eax, edx
    ret
