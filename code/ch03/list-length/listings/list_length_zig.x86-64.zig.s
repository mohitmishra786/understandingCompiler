# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
#   zig/list.zig
list_length_zig:
    xor     eax, eax
    test    rdi, rdi
    je      .L2
    nop     WORD PTR [rax+rax+0]
.L1:
    add     rax, 1
    mov     rdi, QWORD PTR [rdi+8]
    test    rdi, rdi
    jne     .L1
.L2:
    ret
