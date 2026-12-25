# Zig 0.17.1, x86-64
# zig build-obj -O Debug -mcpu=baseline zig/add.zig
add_zig:
    push    rbp
    mov     rbp, rsp
    push    rbx
    sub     rsp, 312
    mov     DWORD PTR [rsp+296], edi
    mov     DWORD PTR [rsp+300], esi
    lea     rax, [rsp]
    mov     edx, 32
    mov     QWORD PTR [rsp+264], rax
    mov     QWORD PTR [rsp+272], rdx
    mov     QWORD PTR [rsp+256], 0
    add     edi, esi
    mov     DWORD PTR [rsp+280], edi
    seto    BYTE PTR [rsp+284]
    mov     al, BYTE PTR [rsp+284]
    mov     DWORD PTR [rsp+288], edi
    seto    BYTE PTR [rsp+292]
    cmp     al, 1
    jne     .L1
    lea     r9, [rsp+256]
    call    integerOverflow
.L1:
    mov     eax, DWORD PTR [rsp+288]
    jmp     .L2
.L2:
    lea     rsp, [rbp-8]
    pop     rbx
    pop     rbp
    ret
