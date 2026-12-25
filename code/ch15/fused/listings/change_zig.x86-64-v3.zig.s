# Zig 0.17.1, x86-64-v3
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=x86_64_v3 \
#   zig/change.zig
change_zig:
    vmulsd  xmm0, xmm0, xmm1
    vsubsd  xmm0, xmm2, xmm0
    ret
