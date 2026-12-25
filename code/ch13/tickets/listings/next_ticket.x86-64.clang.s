# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ticket.c
next_ticket:
    mov     eax, 1
    lock    xadd dword ptr [rip + last_ticket], eax
    inc     eax
    ret
