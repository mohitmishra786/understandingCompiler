# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ticket.c
one_more:
    lock    inc dword ptr [rip + last_ticket]
    ret
