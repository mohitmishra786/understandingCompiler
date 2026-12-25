# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/mail.c
put_release:
    mov     dword ptr [rdi], esi
    mov     dword ptr [rdi + 64], 1
    ret
