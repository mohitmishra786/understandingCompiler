# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/share.c
count_up:
    mov     rax, rdi
    mov     qword ptr [rdi], rsi
    lea     rcx, [rsi + 1]
    mov     qword ptr [rdi + 8], rcx
    add     rsi, 2
    mov     qword ptr [rdi + 16], rsi
    ret
