# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/parcel.c
parcel_price:
    push    rbx
    mov     ebx, edi
    cmp     edi, 21
    jl      .LBB0_2
    call    ask_for_help@PLT
.LBB0_2:
    add     ebx, ebx
    mov     eax, ebx
    pop     rbx
    ret
