# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/share.rs
share_out_rs:
    push    rax
    test    rsi, rsi
    je      .LBB0_4
    mov     rax, rsi
    not     rax
    movabs  rcx, -9223372036854775808
    xor     rcx, rdi
    or      rcx, rax
    je      .LBB0_2
    mov     rax, rdi
    or      rax, rsi
    shr     rax, 32
    je      .LBB0_7
    mov     rax, rdi
    cqo
    idiv    rsi
    pop     rcx
    ret
.LBB0_7:
    mov     eax, edi
    xor     edx, edx
    div     esi
    pop     rcx
    ret
.LBB0_4:
    lea     rdi, [rip + .Lanon.1]
    call    qword ptr [rip + panic_const_div_by_zero@GOTPCREL]
    jmp     .LBB0_5
.LBB0_2:
    lea     rdi, [rip + .Lanon.1]
    call    qword ptr [rip + panic_const_div_overflow@GOTPCREL]
.LBB0_5:
    ud2
    call    qword ptr [rip + panic_cannot_unwind@GOTPCREL]
.Lanon.1:
    .quad   .Lanon.0
