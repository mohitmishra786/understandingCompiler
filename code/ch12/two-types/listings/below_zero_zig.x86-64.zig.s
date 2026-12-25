# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/sign.zig
below_zero_zig:
    movmskps eax, xmm0
    and     eax, 1
    ret
