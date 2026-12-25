# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/lock.zig
take_key_zig:
.L1:
    mov     eax, 1
    xchg    DWORD PTR [rdi], eax
    test    eax, eax
    je      .L3
.L2:
    mov     eax, DWORD PTR [rdi]
    test    eax, eax
    jne     .L2
    jmp     .L1
.L3:
    ret
