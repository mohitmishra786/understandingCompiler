# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/left_on.rs
left_on_rs:
    andn    rax, rsi, rdi
    popcnt  rax, rax
    ret
