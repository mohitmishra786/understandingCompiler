# Clang 23.1.8, x86-64-windows
# clang -std=c17 -O2 --target=x86_64-pc-windows-msvc -S -masm=intel \
#   c/calls.c
call_five:
    sub     rsp, 40
    mov     dword ptr [rsp + 32], 5
    mov     edx, 2
    mov     r8d, 3
    mov     r9d, 4
    call    five
    inc     eax
    add     rsp, 40
    ret
