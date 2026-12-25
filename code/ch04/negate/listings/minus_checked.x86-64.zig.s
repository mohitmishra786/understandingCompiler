# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseSafe -fomit-frame-pointer -mcpu=baseline \
#   zig/negate.zig
minus_checked:
    neg     edi
    jo      .L1
    mov     eax, edi
    ret
.L1:
    push    rax
    call    .text.unlikely.
