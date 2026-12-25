# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/guard.rs
price_rs:
    cmp     rdi, qword ptr [rip + plain_rs@GOTPCREL]
    je      .LBB1_1
    mov     rax, rdi
    mov     edi, esi
    jmp     rax
.LBB1_1:
    lea     eax, [rsi + 3]
    test    esi, esi
    cmovns  eax, esi
    sar     eax, 2
    add     eax, esi
    ret
