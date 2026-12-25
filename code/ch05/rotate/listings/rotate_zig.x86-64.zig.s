# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/rotate.zig
rotate_zig:
    mov     ecx, esi
    mov     eax, edi
    rol     eax, cl
    ret
