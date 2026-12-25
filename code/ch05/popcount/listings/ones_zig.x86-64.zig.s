# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/popcount.zig
ones_zig:
    mov     eax, edi
    shr     eax, 1
    and     eax, 0x55555555
    sub     edi, eax
    mov     eax, edi
    and     eax, 0x33333333
    shr     edi, 2
    and     edi, 0x33333333
    add     edi, eax
    mov     eax, edi
    shr     eax, 4
    add     eax, edi
    and     eax, 0xf0f0f0f
    imul    eax, eax, 0x1010101
    shr     eax, 24
    ret
