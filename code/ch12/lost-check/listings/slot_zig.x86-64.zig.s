# Zig 0.17.1, x86-64
# zig build-obj -O ReleaseSafe -fomit-frame-pointer -mcpu=baseline \
#   zig/slot.zig
slot_zig:
    test    edi, edi
    jns     .L1
    neg     edi
    jo      .L2
.L1:
    xor     eax, eax
    test    edi, edi
    cmovg   eax, edi
    imul    rcx, rax, 0x66666667
    shr     rcx, 34
    add     ecx, ecx
    lea     ecx, [rcx+rcx*4]
    sub     eax, ecx
    ret
.L2:
    push    rax
    call    .text.unlikely.
