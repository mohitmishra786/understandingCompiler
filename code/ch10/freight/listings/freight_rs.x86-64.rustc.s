# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/freight.rs
freight_rs:
    xor     eax, eax
    xor     ecx, ecx
.LBB0_1:
    movsxd  rdx, dword ptr [rdi + rcx]
    add     rcx, 4
    cmp     edx, esi
    lea     r8, [rdx + 2*rdx]
    cmovle  r8, rdx
    add     rax, r8
    cmp     rcx, 4000
    jne     .LBB0_1
    ret
