# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/light.c
act:
    cmp     edi, 4
    ja      .L5
    mov     edi, edi
    jmp     [QWORD PTR .L8[0+rdi*8]]
.L8:
    .quad   .L12
    .quad   .L11
    .quad   .L10
    .quad   .L9
    .quad   .L7
.L9:
    jmp     brake
.L7:
    jmp     call_service
.L12:
    jmp     stop
.L11:
    jmp     get_ready
.L10:
    jmp     drive
.L5:
    ret
