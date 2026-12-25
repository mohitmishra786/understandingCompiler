# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/pixel.zig
green_zig:
    mov     eax, edi
    shr     eax, 5
    and     eax, 63
    ret
