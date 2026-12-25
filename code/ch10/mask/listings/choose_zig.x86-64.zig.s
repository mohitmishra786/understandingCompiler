# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/mask.zig
choose_zig:
    lea     eax, [rdi-1]
    mov     ecx, edi
    neg     ecx
    and     ecx, esi
    and     eax, edx
    or      eax, ecx
    ret
