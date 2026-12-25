# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/room.c
left_enters:
    mov     dword ptr [rdi], 1
    mov     eax, dword ptr [rdi + 64]
    test    eax, eax
    sete    al
    ret
