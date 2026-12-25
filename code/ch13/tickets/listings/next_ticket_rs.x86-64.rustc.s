# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/ticket.rs
next_ticket_rs:
    mov     eax, 1
    lock    xadd dword ptr [rip + LAST_TICKET], eax
    inc     eax
    ret
