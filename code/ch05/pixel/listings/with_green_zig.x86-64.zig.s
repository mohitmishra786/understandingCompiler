# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/pixel.zig
with_green_zig:
    and     edi, 63519
    and     esi, 63
    shl     esi, 5
    lea     eax, [rsi+rdi]
    ret
