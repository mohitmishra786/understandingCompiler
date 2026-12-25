# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/lowest.rs
is_power_of_two_rs:
    lea     eax, [rdi - 1]
    xor     edi, eax
    cmp     edi, eax
    seta    al
    ret
