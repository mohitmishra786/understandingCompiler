# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/keep.c
twice_the_sensor:
    push    rax
    lea     rdi, [rsp + 4]
    call    read_sensor@PLT
    mov     eax, dword ptr [rsp + 4]
    add     eax, eax
    pop     rcx
    ret
