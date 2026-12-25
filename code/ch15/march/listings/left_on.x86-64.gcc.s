# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/swim.c
left_on:
    not     rsi
    mov     rax, rdi
    sub     rsp, 8
    mov     rdi, rsi
    and     rdi, rax
    call    __popcountdi2
    add     rsp, 8
    ret
