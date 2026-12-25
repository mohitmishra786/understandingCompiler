# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/addresses.c
set_sample:
    mov     dword ptr [rdi], esi
    movsxd  rax, esi
    mov     qword ptr [rdi + 8], rax
    mov     word ptr [rdi + 16], ax
    mov     byte ptr [rdi + 18], al
    ret
