# Go 1.26.12, x86-64
# go build go/budget.go
lineKey:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L2
    push    rbp
    mov     rbp, rsp
    sub     rsp, 24
    mov     eax, DWORD PTR [rsp+40]
    mov     ebx, DWORD PTR [rsp+44]
    mov     ecx, DWORD PTR [rsp+48]
    call    main.pointKey
    mov     DWORD PTR [rsp+20], eax
    mov     eax, DWORD PTR [rsp+52]
    mov     ebx, DWORD PTR [rsp+56]
    mov     ecx, DWORD PTR [rsp+60]
    call    main.pointKey
    shr     eax, 1
    mov     edx, DWORD PTR [rsp+20]
    xor     eax, edx
    add     rsp, 24
    pop     rbp
    ret
.L2:
    call    runtime.morestack_noctxt.abi0
    jmp     .L1
