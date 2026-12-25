# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/drop.rs
unboxed_price:
    push    rbx
    mov     ebx, dword ptr [rdi]
    mov     esi, 4
    mov     edx, 4
    call    qword ptr [rip + rust_dealloc@GOTPCREL]
    mov     edi, ebx
    pop     rbx
    jmp     qword ptr [rip + price@GOTPCREL]
