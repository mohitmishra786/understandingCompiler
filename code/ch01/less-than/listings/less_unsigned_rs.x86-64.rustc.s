# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/less.rs
less_unsigned_rs:
    cmp     edi, esi
    setb    al
    ret
