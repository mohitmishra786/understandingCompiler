# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/left_on.zig
left_on_zig:
    not     rsi
    and     rsi, rdi
    mov     rax, rsi
    shr     rax, 1
    movabs  rcx, 0x5555555555555555
    and     rcx, rax
    sub     rsi, rcx
    movabs  rax, 0x3333333333333333
    mov     rcx, rsi
    and     rcx, rax
    shr     rsi, 2
    and     rax, rsi
    add     rax, rcx
    mov     rcx, rax
    shr     rcx, 4
    add     rcx, rax
    movabs  rdx, 0xf0f0f0f0f0f0f0f
    and     rdx, rcx
    movabs  rax, 0x101010101010101
    imul    rax, rdx
    shr     rax, 56
    ret
