# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/calc.c
add:
    movzx   eax, byte ptr [rdi]
    add     rsi, rax
    movzx   eax, byte ptr [rdi + 1]
    lea     rcx, [rip + steps]
    add     rdi, 2
    jmp     qword ptr [rcx + 8*rax]
