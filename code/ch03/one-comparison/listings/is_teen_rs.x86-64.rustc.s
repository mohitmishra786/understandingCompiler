# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/range.rs
is_teen_rs:
    add     edi, -13
    cmp     edi, 7
    setb    al
    ret
