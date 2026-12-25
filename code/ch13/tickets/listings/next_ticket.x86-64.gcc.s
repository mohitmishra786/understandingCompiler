# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ticket.c
next_ticket:
    mov     eax, 1
    lock    xadd DWORD PTR last_ticket[rip], eax
    add     eax, 1
    ret
