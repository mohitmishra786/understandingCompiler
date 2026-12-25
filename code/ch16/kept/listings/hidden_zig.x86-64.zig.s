# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/kept.zig
hidden_zig:
    mov     DWORD PTR [rsp-20], 0x425d4
    test    edi, edi
    jle     .L4
    xor     eax, eax
    lea     rcx, [rsp-20]
    lea     rdx, [rsp-8]
    mov     esi, 0xcccccccd
    jmp     .L2
    nop
.L1:
    add     eax, 1
    cmp     eax, edi
    je      .L4
.L2:
    mov     QWORD PTR [rsp-8], rcx
    mov     QWORD PTR [rsp-16], rdx
    mov     r9d, DWORD PTR [rsp-20]
    mov     r8d, 1
    cmp     r9d, 10
    jb      .L1
    cs      nop WORD PTR [rax+rax+0]
    nop     DWORD PTR [rax+0]
.L3:
    mov     r10d, r9d
    add     r8d, 1
    mov     r9d, r9d
    imul    r9, rsi
    shr     r9, 35
    cmp     r10d, 99
    ja      .L3
    jmp     .L1
.L4:
    ret
