# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/negate.zig
minus_wrapping:
    mov     eax, edi
    neg     eax
    ret
