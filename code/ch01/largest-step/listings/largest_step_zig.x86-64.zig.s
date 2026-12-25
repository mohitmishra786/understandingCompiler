# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseSmall -fomit-frame-pointer -mcpu=baseline \
#   zig/step.zig
largest_step_zig:
    xor     eax, eax
    push    1
    pop     rcx
.L1:
    cmp     rsi, rcx
    je      .L2
    mov     edx, DWORD PTR [rdi+rcx*4]
    sub     edx, DWORD PTR [rdi+rcx*4-4]
    cmp     eax, edx
    cmovle  eax, edx
    inc     rcx
    jmp     .L1
.L2:
    ret
