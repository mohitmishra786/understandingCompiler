# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/mail.zig
put_zig:
    mov     DWORD PTR [rdi], edx
    mov     DWORD PTR [rsi], 1
    ret
