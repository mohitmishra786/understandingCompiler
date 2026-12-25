# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/until_one.rs
until_one_rs:
    cmp     edi, 1
    je      .LBB0_3
.LBB0_1:
    mov     eax, edi
    shr     eax
    test    dil, 1
    lea     edi, [rdi + 2*rdi + 1]
    cmove   edi, eax
    cmp     edi, 1
    jne     .LBB0_1
.LBB0_3:
    mov     eax, 1
    ret
