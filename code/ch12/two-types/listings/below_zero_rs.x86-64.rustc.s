# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/sign.rs
below_zero_rs:
    movmskps eax, xmm0
    and     eax, 1
    ret
