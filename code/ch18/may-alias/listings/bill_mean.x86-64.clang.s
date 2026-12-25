# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bill.c
bill_mean:
    mov     eax, dword ptr [rdi]
    movabs  rcx, 4607182418800017408
    mov     qword ptr [rsi], rcx
    add     eax, eax
    ret
