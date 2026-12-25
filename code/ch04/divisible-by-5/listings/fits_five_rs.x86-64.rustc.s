# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/five.rs
fits_five_rs:
    imul    eax, edi, -858993459
    cmp     eax, 858993460
    setb    al
    ret
