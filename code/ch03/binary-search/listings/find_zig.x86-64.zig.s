# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/search.zig
find_zig:
    mov     rax, -1
    test    rsi, rsi
    je      .L3
    xor     ecx, ecx
    jmp     .L2
.L1:
    mov     rsi, r8
    cmp     rcx, rsi
    jae     .L3
.L2:
    mov     r8, rsi
    sub     r8, rcx
    shr     r8, 1
    add     r8, rcx
    mov     r9d, DWORD PTR [rdi+r8*4]
    cmp     r9d, edx
    je      .L4
    jge     .L1
    add     r8, 1
    mov     rcx, r8
    cmp     rcx, rsi
    jb      .L2
.L3:
    ret
.L4:
    mov     rax, r8
    ret
