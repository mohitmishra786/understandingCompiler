# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/order.c
add_previous:
    cmp     rsi, 2
    jl      .LBB0_3
    mov     eax, dword ptr [rdi]
    mov     ecx, 1
.LBB0_2:
    add     eax, dword ptr [rdi + 4*rcx]
    mov     dword ptr [rdi + 4*rcx], eax
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
