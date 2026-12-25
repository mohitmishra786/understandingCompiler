# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/calc.c
twice:
    movzx   eax, byte ptr [rdi]
    lea     rcx, [rip + steps]
    inc     rdi
    add     rsi, rsi
    jmp     qword ptr [rcx + 8*rax]
