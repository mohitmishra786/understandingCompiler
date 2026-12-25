# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/zeros.rs
count_zeros_rs:
    xor     eax, eax
    test    rsi, rsi
    je      .LBB0_3
    xor     ecx, ecx
.LBB0_2:
    cmp     dword ptr [rdi + 4*rcx], 1
    adc     rax, 0
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
