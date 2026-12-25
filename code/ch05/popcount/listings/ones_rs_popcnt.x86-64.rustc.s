# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C target-feature=+popcnt \
#   -C llvm-args=-x86-asm-syntax=intel rust/popcount.rs
ones_rs:
    popcnt  eax, edi
    ret
