# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/matches.rs
matches_once_rs:
    cmp     rsi, rcx
    ja      .LBB1_5
    xor     eax, eax
    test    rsi, rsi
    je      .LBB1_4
    xor     ecx, ecx
.LBB1_3:
    mov     r8d, dword ptr [rdi + 4*rcx]
    xor     r9d, r9d
    cmp     r8d, dword ptr [rdx + 4*rcx]
    lea     rcx, [rcx + 1]
    sete    r9b
    add     rax, r9
    cmp     rsi, rcx
    jne     .LBB1_3
.LBB1_4:
    ret
.LBB1_5:
    push    rax
    lea     rax, [rip + .Lanon.1]
    xor     edi, edi
    mov     rdx, rcx
    mov     rcx, rax
    call    qword ptr [rip + slice_index_fail@GOTPCREL]
.Lanon.1:
    .quad   .Lanon.0
