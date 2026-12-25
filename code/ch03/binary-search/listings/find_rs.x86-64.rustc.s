# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/search.rs
find_rs:
    push    rax
    mov     rax, -1
    test    rsi, rsi
    je      .LBB0_11
    xor     r9d, r9d
    mov     r8, rsi
    jmp     .LBB0_2
.LBB0_4:
    mov     r8, rcx
    cmp     r9, r8
    jae     .LBB0_11
.LBB0_2:
    mov     rcx, r8
    sub     rcx, r9
    shr     rcx
    add     rcx, r9
    cmp     rcx, rsi
    jae     .LBB0_7
    cmp     dword ptr [rdi + 4*rcx], edx
    setl    r11b
    setg    r10b
    sub     r10b, r11b
    cmp     r10b, 1
    je      .LBB0_4
    movzx   r9d, r10b
    cmp     r9d, 255
    jne     .LBB0_6
    inc     rcx
    mov     r9, rcx
    cmp     r9, r8
    jb      .LBB0_2
.LBB0_11:
    pop     rcx
    ret
.LBB0_6:
    mov     rax, rcx
    pop     rcx
    ret
.LBB0_7:
    lea     rdx, [rip + .Lanon.1]
    mov     rdi, rcx
    call    qword ptr [rip + panic_bounds_check@GOTPCREL]
    ud2
    call    qword ptr [rip + panic_cannot_unwind@GOTPCREL]
.Lanon.1:
    .quad   .Lanon.0
