# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/sum.rs
sum_checked_rs:
    test    rsi, rsi
    je      .LBB2_1
    shl     rsi, 2
    xor     eax, eax
    xor     ecx, ecx
.LBB2_5:
    add     eax, dword ptr [rdi + rcx]
    jo      .LBB2_6
    add     rcx, 4
    cmp     rsi, rcx
    jne     .LBB2_5
    mov     dword ptr [rdx], eax
    mov     al, 1
    ret
.LBB2_1:
    xor     eax, eax
    mov     dword ptr [rdx], eax
    mov     al, 1
    ret
.LBB2_6:
    xor     eax, eax
    ret
