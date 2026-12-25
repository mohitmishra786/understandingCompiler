# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel wrong/ticket.c
next_ticket:
    mov     eax, dword ptr [rip + last_ticket]
    inc     eax
    mov     dword ptr [rip + last_ticket], eax
    ret
