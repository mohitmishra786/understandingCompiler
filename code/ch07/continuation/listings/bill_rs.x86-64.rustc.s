# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/steps.rs
bill_rs:
    lea     eax, [rdi + 2*rdi]
    add     eax, esi
    inc     eax
    ret
