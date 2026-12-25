# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/vowel.rs
is_vowel_rs:
    lea     ecx, [rdi - 97]
    cmp     cl, 21
    setb    dl
    mov     eax, 1065233
    shr     eax, cl
    and     al, dl
    ret
