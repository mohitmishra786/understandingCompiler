# Go 1.26.12, x86-64
# go build go/kept.go
hidden:
    xor     ecx, ecx
    jmp     .L2
.L1:
    mov     QWORD PTR [rip+main.sink], rbx
    inc     rcx
.L2:
    cmp     rax, rcx
    jle     .L5
    mov     edx, DWORD PTR [rip+main.number]
    mov     ebx, 1
    xchg    ax, ax
    jmp     .L4
.L3:
    mov     edx, edx
    mov     esi, 0xcccccccd
    imul    rdx, rsi
    shr     rdx, 35
    inc     rbx
.L4:
    cmp     edx, 9
    ja      .L3
    jmp     .L1
.L5:
    ret
