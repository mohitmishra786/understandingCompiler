# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/primes.rs
prime_rs:
    mov     eax, edi
    lea     rcx, [rip + PRIMES]
    movzx   eax, byte ptr [rax + rcx]
    ret
