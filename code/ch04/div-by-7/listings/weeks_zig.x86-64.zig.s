# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/week.zig
weeks_zig:
    mov     eax, edi
    imul    rax, rax, 0x24924925
    shr     rax, 32
    sub     edi, eax
    shr     edi, 1
    add     eax, edi
    shr     eax, 2
    ret
