# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/keep.c
twice_the_sensor:
    sub     rsp, 24
    lea     rdi, [rsp+12]
    call    read_sensor
    mov     eax, DWORD PTR [rsp+12]
    add     rsp, 24
    add     eax, eax
    ret
