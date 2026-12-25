# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/room.rs
enter_rs:
    mov     dword ptr [rdi], 1
    lock    or dword ptr [rsp - 64], 0
    mov     eax, dword ptr [rsi]
    test    eax, eax
    sete    al
    ret
