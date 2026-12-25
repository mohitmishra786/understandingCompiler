# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ticket.c
one_more:
    lock    add DWORD PTR last_ticket[rip], 1
    ret
