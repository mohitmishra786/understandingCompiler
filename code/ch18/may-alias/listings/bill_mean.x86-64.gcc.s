# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bill.c
bill_mean:
    mov     eax, DWORD PTR [rdi]
    mov     rdx, QWORD PTR .LC0[rip]
    add     eax, eax
    mov     QWORD PTR [rsi], rdx
    ret
.LC0:
    .long   0
    .long   1072693248
