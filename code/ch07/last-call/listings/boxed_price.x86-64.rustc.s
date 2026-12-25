# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/drop.rs
boxed_price:
    push    rbp
    push    rbx
    push    rax
    mov     rbx, rdi
    mov     edi, dword ptr [rdi]
    call    qword ptr [rip + price@GOTPCREL]
    mov     ebp, eax
    mov     esi, 4
    mov     edx, 4
    mov     rdi, rbx
    call    qword ptr [rip + rust_dealloc@GOTPCREL]
    mov     eax, ebp
    add     rsp, 8
    pop     rbx
    pop     rbp
    ret
