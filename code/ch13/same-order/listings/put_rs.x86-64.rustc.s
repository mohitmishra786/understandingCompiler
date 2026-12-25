# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/mail.rs
put_rs:
    mov     dword ptr [rdi], edx
    mov     dword ptr [rsi], 1
    ret
