# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseSmall -fomit-frame-pointer -mcpu=baseline \
#   zig/zeros.zig
count_zeros_zig:
    xor     eax, eax
    xor     ecx, ecx
.L1:
    cmp     rsi, rcx
    je      .L2
    cmp     DWORD PTR [rdi+rcx*4], 1
    adc     rax, 0
    inc     rcx
    jmp     .L1
.L2:
    ret
