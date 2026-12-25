# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/cheaper.zig
cheaper_zig:
    mov     eax, esi
    cmp     edi, esi
    cmovl   eax, edi
    ret
