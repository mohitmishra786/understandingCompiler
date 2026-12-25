# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/invert.cc
invert:
    mov     rax, qword ptr [rdi]
    cmp     qword ptr [rdi + 8], rax
    je      .LBB0_3
    xor     ecx, ecx
.LBB0_2:
    not     byte ptr [rax + rcx]
    inc     rcx
    mov     rax, qword ptr [rdi]
    mov     rdx, qword ptr [rdi + 8]
    sub     rdx, rax
    cmp     rcx, rdx
    jb      .LBB0_2
.LBB0_3:
    ret
