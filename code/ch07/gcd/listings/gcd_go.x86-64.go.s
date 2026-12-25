# Go 1.26.12, x86-64
# go build go/gcd.go
gcd:
.L1:
    cmp     rsp, QWORD PTR [r14+16]
    jbe     .L4
    push    rbp
    mov     rbp, rsp
    sub     rsp, 8
    test    ebx, ebx
    je      .L3
    xor     edx, edx
    div     ebx
    test    edx, edx
    je      .L2
    mov     eax, ebx
    mov     ecx, edx
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ebx, edx
    call    .L1
    mov     ebx, eax
.L2:
    mov     eax, ebx
    add     rsp, 8
    pop     rbp
    ret
.L3:
    add     rsp, 8
    pop     rbp
    ret
.L4:
    mov     DWORD PTR [rsp+8], eax
    mov     DWORD PTR [rsp+12], ebx
    call    runtime.morestack_noctxt.abi0
    mov     eax, DWORD PTR [rsp+8]
    mov     ebx, DWORD PTR [rsp+12]
    jmp     .L1
