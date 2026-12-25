# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/kept.rs
hidden_rs:
    test    edi, edi
    jle     .LBB1_4
    xor     eax, eax
    lea     rcx, [rsp - 8]
    mov     edx, 3435973837
    lea     rsi, [rsp - 4]
    jmp     .LBB1_2
.LBB1_3:
    inc     eax
    mov     dword ptr [rsp - 4], r8d
    cmp     eax, edi
    je      .LBB1_4
.LBB1_2:
    mov     dword ptr [rsp - 8], 271828
    mov     r9d, dword ptr [rsp - 8]
    mov     r8d, 1
    cmp     r9d, 10
    jb      .LBB1_3
.LBB1_5:
    mov     r10d, r9d
    mov     r9d, r9d
    imul    r9, rdx
    shr     r9, 35
    inc     r8d
    cmp     r10d, 99
    ja      .LBB1_5
    jmp     .LBB1_3
.LBB1_4:
    ret
