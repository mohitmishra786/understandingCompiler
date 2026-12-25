# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/keep.c
total:
    push    rbx
    mov     rbx, rdi
    call    tax
    mov     rdx, rax
    lea     rax, [rbx+rbx*4]
    pop     rbx
    add     rax, rdx
    ret
