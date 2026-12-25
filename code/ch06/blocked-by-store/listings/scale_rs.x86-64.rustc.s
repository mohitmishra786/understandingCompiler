# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/scale.rs
scale_rs:
    test    rsi, rsi
    je      .LBB0_3
    mov     eax, dword ptr [rdx]
    shl     rsi, 2
    xor     ecx, ecx
.LBB0_2:
    mov     edx, dword ptr [rdi + rcx]
    imul    edx, eax
    mov     dword ptr [rdi + rcx], edx
    add     rcx, 4
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
