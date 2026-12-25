# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/half.zig
half_size_zig:
    mov     eax, edi
    shr     eax, 1
    ret
