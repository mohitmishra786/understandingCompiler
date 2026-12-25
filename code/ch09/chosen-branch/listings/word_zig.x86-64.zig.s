# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/bytes.zig
word_zig:
    mov     eax, edi
    bswap   eax
    ret
