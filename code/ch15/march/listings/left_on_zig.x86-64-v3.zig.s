# Zig 0.17.1, x86-64-v3
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=x86_64_v3 \
#   zig/left_on.zig
left_on_zig:
    andn    rax, rsi, rdi
    popcnt  rax, rax
    ret
