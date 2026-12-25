# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/guard.cc
price_guarded:
    mov     rax, qword ptr [rdi]
    lea     rcx, [rip + _ZTV5Plain+16]
    cmp     rax, rcx
    je      .LBB1_1
    jmp     qword ptr [rax]
.LBB1_1:
    lea     eax, [rsi + 3]
    test    esi, esi
    cmovns  eax, esi
    sar     eax, 2
    add     eax, esi
    ret
