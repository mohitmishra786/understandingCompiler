# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/times.rs
times_45_rs:
    lea     eax, [rdi + 8*rdi]
    lea     eax, [rax + 4*rax]
    ret
