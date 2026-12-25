# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C llvm-args=-unroll-count=1 \
#   -C llvm-args=-x86-asm-syntax=intel rust/digits.rs
number_rs:
    test    rsi, rsi
    je      .LBB1_1
    neg     rsi
    mov     ecx, 1
    xor     eax, eax
.LBB1_3:
    movzx   edx, byte ptr [rdi + rcx - 1]
    add     dl, -48
    cmp     dl, 10
    jae     .LBB1_4
    lea     rax, [rax + 4*rax]
    movzx   edx, dl
    lea     rax, [rdx + 2*rax]
    lea     rdx, [rsi + rcx]
    inc     rdx
    inc     rcx
    cmp     rdx, 1
    jne     .LBB1_3
    ret
.LBB1_1:
    xor     eax, eax
    ret
.LBB1_4:
    neg     rcx
    mov     rax, rcx
    ret
