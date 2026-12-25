# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseSafe -fomit-frame-pointer -mcpu=baseline \
#   zig/sum.zig
sum_zig:
    xor     eax, eax
    test    rsi, rsi
    je      .L2
    xor     ecx, ecx
    nop     DWORD PTR [rax+0]
.L1:
    add     eax, DWORD PTR [rdi+rcx*4]
    jo      .L3
    add     rcx, 1
    cmp     rsi, rcx
    jne     .L1
.L2:
    ret
.L3:
    push    rax
    call    .text.unlikely.
