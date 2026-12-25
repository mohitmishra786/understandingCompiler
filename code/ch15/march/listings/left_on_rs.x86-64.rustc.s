# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/left_on.rs
left_on_rs:
    not     rsi
    and     rsi, rdi
    mov     rax, rsi
    shr     rax
    movabs  rcx, 6148914691236517205
    and     rcx, rax
    sub     rsi, rcx
    movabs  rax, 3689348814741910323
    mov     rcx, rsi
    and     rcx, rax
    shr     rsi, 2
    and     rax, rsi
    add     rax, rcx
    mov     rcx, rax
    shr     rcx, 4
    add     rcx, rax
    movabs  rdx, 1085102592571150095
    and     rdx, rcx
    movabs  rax, 72340172838076673
    imul    rax, rdx
    shr     rax, 56
    ret
