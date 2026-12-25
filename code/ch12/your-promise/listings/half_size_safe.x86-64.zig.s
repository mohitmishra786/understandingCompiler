# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseSafe -fomit-frame-pointer -mcpu=baseline \
#   zig/half.zig
half_size_zig:
    test    edi, edi
    js      .L1
    shr     edi, 1
    mov     eax, edi
    ret
.L1:
    push    rax
    call    .text.unlikely.
