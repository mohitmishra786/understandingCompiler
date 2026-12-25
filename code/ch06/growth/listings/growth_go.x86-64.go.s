# Go 1.26.12, x86-64
# go build go/growth.go
growth:
    mov     QWORD PTR [rsp+8], rax
    xor     ecx, ecx
    movss   xmm0, DWORD PTR [rip+$f32.3f800000]
    jmp     .L2
.L1:
    mulss   xmm0, DWORD PTR [rax+rcx*4]
    inc     rcx
.L2:
    cmp     rbx, rcx
    jg      .L1
    ret
