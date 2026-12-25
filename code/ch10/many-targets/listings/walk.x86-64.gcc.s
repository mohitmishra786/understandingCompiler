# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/robot.c
walk:
    mov     r10, rdi
    test    rdx, rdx
    jle     .L14
    lea     rdi, [rsi+rdx]
    xor     r8d, r8d
    mov     edx, 1
    xor     r9d, r9d
    movabs  r11, -3689348814741910323
.L13:
    cmp     BYTE PTR [rsi], 7
    ja      .L6
    movzx   ecx, BYTE PTR [rsi]
    jmp     [QWORD PTR .L5[0+rcx*8]]
.L5:
    .quad   .L12
    .quad   .L11
    .quad   .L10
    .quad   .L9
    .quad   .L8
    .quad   .L7
    .quad   .L15
    .quad   .L4
.L15:
    xor     r8d, r8d
    xor     r9d, r9d
.L6:
    add     rsi, 1
    cmp     rsi, rdi
    jne     .L13
    mov     QWORD PTR [r10], r9
    mov     rax, r10
    mov     QWORD PTR [r10+8], r8
    mov     QWORD PTR [r10+16], rdx
    ret
.L7:
    mov     rax, rdx
    mul     r11
    shr     rdx, 2
    jmp     .L6
.L11:
    sub     r8, rdx
    jmp     .L6
.L4:
    mov     rax, r8
    mov     r8, r9
    neg     rax
    mov     r9, rax
    jmp     .L6
.L12:
    add     r8, rdx
    jmp     .L6
.L9:
    sub     r9, rdx
    jmp     .L6
.L10:
    add     r9, rdx
    jmp     .L6
.L8:
    lea     rdx, [rdx+rdx*2]
    and     edx, 63
    jmp     .L6
.L14:
    mov     edx, 1
    xor     r8d, r8d
    xor     r9d, r9d
    mov     rax, r10
    mov     QWORD PTR [r10], r9
    mov     QWORD PTR [r10+8], r8
    mov     QWORD PTR [r10+16], rdx
    ret
