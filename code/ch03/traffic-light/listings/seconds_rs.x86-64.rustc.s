# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/light.rs
seconds_rs:
    mov     eax, edi
    lea     rcx, [rip + .Lswitch.table.seconds_rs]
    movzx   eax, byte ptr [rax + rcx]
    ret
