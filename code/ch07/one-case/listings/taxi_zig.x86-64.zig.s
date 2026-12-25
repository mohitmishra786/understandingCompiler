# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/fare.zig
taxi_zig:
    lea     eax, [rdi*2+4]
    ret
