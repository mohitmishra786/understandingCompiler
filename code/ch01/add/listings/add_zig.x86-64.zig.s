# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/add.zig
add_zig:
    lea     eax, [rdi+rsi]
    ret
