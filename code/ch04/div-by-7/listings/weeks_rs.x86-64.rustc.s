# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/week.rs
weeks_rs:
    mov     eax, edi
    movabs  rcx, 2635249153617166336
    mul     rcx
    mov     rax, rdx
    ret
