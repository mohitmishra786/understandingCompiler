# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/orders.rs
open_cents_rs:
    test    rsi, rsi
    je      .LBB1_1
    add     rdi, 12
    xor     eax, eax
    jmp     .LBB1_4
.LBB1_6:
    movsxd  rcx, ecx
    add     rax, rcx
    add     rdi, 16
    dec     rsi
    je      .LBB1_2
.LBB1_4:
    cmp     dword ptr [rdi], 0
    mov     ecx, 0
    jne     .LBB1_6
    mov     ecx, dword ptr [rdi - 4]
    jmp     .LBB1_6
.LBB1_1:
    xor     eax, eax
.LBB1_2:
    ret
