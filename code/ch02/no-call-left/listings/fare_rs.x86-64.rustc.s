# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/fare.rs
fare_rs:
    lea     edi, [rdi + 4*rdi]
    shl     edi, 4
    add     edi, 120
    mov     eax, edi
    sar     eax, 3
    sub     edi, eax
    jmp     qword ptr [rip + log_fare@GOTPCREL]
