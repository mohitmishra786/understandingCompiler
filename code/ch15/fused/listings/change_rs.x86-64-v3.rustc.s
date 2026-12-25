# rustc 1.100.1, x86-64-v3
# rustc --crate-type=lib --emit=asm -O -C target-cpu=x86-64-v3 \
#   -C llvm-args=-x86-asm-syntax=intel rust/change.rs
change_rs:
    vmulsd  xmm0, xmm0, xmm1
    vsubsd  xmm0, xmm2, xmm0
    ret
