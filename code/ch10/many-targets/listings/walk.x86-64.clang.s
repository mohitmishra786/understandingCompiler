# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/robot.c
walk:
    movups  xmm0, xmmword ptr [rip + .L__const.walk.p]
    movups  xmmword ptr [rdi], xmm0
    mov     qword ptr [rdi + 16], 1
    test    rdx, rdx
    jle     .LBB0_1
    push    rbx
    mov     rcx, rdx
    mov     eax, 1
    xor     r11d, r11d
    lea     r8, [rip + .LJTI0_0]
    movabs  r10, 7378697629483820647
    xor     ebx, ebx
    xor     r9d, r9d
    jmp     .LBB0_5
.LBB0_11:
    lea     rdx, [rax + 2*rax]
    add     rdx, 63
    lea     rax, [rax + 2*rax]
    test    rax, rax
    cmovns  rdx, rax
    and     rdx, -64
    sub     rax, rdx
.LBB0_15:
    inc     rbx
    cmp     rcx, rbx
    je      .LBB0_2
.LBB0_5:
    movzx   edx, byte ptr [rsi + rbx]
    cmp     rdx, 7
    ja      .LBB0_15
    movsxd  rdx, dword ptr [r8 + 4*rdx]
    add     rdx, r8
    jmp     rdx
.LBB0_7:
    add     r11, rax
    jmp     .LBB0_15
.LBB0_9:
    add     r9, rax
    jmp     .LBB0_15
.LBB0_10:
    sub     r9, rax
    jmp     .LBB0_15
.LBB0_14:
    mov     rdx, r11
    neg     rdx
    mov     r11, r9
    mov     r9, rdx
    jmp     .LBB0_15
.LBB0_8:
    sub     r11, rax
    jmp     .LBB0_15
.LBB0_12:
    imul    r10
    mov     rax, rdx
    shr     rdx, 63
    sar     rax
    add     rax, rdx
    jmp     .LBB0_15
.LBB0_13:
    xor     r11d, r11d
    xor     r9d, r9d
    jmp     .LBB0_15
.LBB0_2:
    mov     qword ptr [rdi + 8], r11
    mov     qword ptr [rdi + 16], rax
    pop     rbx
    jmp     .LBB0_3
.LBB0_1:
    xor     r9d, r9d
.LBB0_3:
    mov     qword ptr [rdi], r9
    mov     rax, rdi
    ret
.LJTI0_0:
    .long   .LBB0_7-.LJTI0_0
    .long   .LBB0_8-.LJTI0_0
    .long   .LBB0_9-.LJTI0_0
    .long   .LBB0_10-.LJTI0_0
    .long   .LBB0_11-.LJTI0_0
    .long   .LBB0_12-.LJTI0_0
    .long   .LBB0_13-.LJTI0_0
    .long   .LBB0_14-.LJTI0_0
.L__const.walk.p:
    .quad   0
    .quad   0
    .quad   1
