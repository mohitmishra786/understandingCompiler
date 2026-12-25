# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel wrong/ticket.c
next_ticket:
    mov     eax, DWORD PTR last_ticket[rip]
    add     eax, 1
    mov     DWORD PTR last_ticket[rip], eax
    ret
