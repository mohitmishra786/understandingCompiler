# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/primes.zig
prime_zig:
    mov     eax, edi
    movzx   eax, BYTE PTR [rax+0]
    and     al, 1
    ret
