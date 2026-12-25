# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/count.zig
commas_zig:
    test    rsi, rsi
    je      .L1
    mov     ecx, esi
    and     ecx, 3
    cmp     rsi, 4
    jae     .L2
    xor     edx, edx
    xor     eax, eax
    jmp     .L4
.L1:
    xor     eax, eax
    ret
.L2:
    and     rsi, -4
    xor     edx, edx
    xor     eax, eax
    cs      nop WORD PTR [rax+rax+0]
    nop     DWORD PTR [rax+rax+0]
.L3:
    xor     r8d, r8d
    cmp     BYTE PTR [rdi+rdx], 44
    sete    r8b
    add     r8, rax
    xor     eax, eax
    cmp     BYTE PTR [rdi+rdx+1], 44
    sete    al
    xor     r9d, r9d
    cmp     BYTE PTR [rdi+rdx+2], 44
    sete    r9b
    add     r9, rax
    add     r9, r8
    xor     eax, eax
    cmp     BYTE PTR [rdi+rdx+3], 44
    sete    al
    add     rax, r9
    add     rdx, 4
    cmp     rsi, rdx
    jne     .L3
    test    rcx, rcx
    je      .L6
.L4:
    add     rdi, rdx
    xor     edx, edx
    nop     WORD PTR [rax+rax+0]
.L5:
    xor     esi, esi
    cmp     BYTE PTR [rdi+rdx], 44
    sete    sil
    add     rax, rsi
    add     rdx, 1
    cmp     rcx, rdx
    jne     .L5
.L6:
    ret
