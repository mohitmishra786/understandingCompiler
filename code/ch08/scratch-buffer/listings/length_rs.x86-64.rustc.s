# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/scratch.rs
length_rs:
    push    rbp
    push    rbx
    push    rax
    mov     ebx, esi
    mov     ebp, edi
    call    qword ptr [rip + rust_no_alloc_shim_is_unstable_v2@GOTPCREL]
    sub     ebx, ebp
    mov     eax, ebx
    add     rsp, 8
    pop     rbx
    pop     rbp
    ret
