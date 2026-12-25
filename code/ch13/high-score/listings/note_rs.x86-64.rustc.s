# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/score.rs
note_rs:
    mov     eax, dword ptr [rdi]
.LBB0_1:
    cmp     eax, esi
    mov     ecx, esi
    cmovg   ecx, eax
    lock    cmpxchg dword ptr [rdi], ecx
    jne     .LBB0_1
    ret
