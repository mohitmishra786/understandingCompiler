# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/matches.rs
matches_rs:
    test    rsi, rsi
    je      .LBB2_1
    lea     rax, [rsi - 1]
    cmp     rcx, rax
    jbe     .LBB2_6
    xor     eax, eax
    xor     ecx, ecx
.LBB2_4:
    mov     r8d, dword ptr [rdi + 4*rcx]
    xor     r9d, r9d
    cmp     r8d, dword ptr [rdx + 4*rcx]
    lea     rcx, [rcx + 1]
    sete    r9b
    add     rax, r9
    cmp     rsi, rcx
    jne     .LBB2_4
    ret
.LBB2_1:
    xor     eax, eax
    ret
.LBB2_6:
    push    rax
    lea     rdx, [rip + .Lanon.2]
    mov     rdi, rcx
    mov     rsi, rcx
    call    qword ptr [rip + panic_bounds_check@GOTPCREL]
.Lanon.2:
    .quad   .Lanon.0
