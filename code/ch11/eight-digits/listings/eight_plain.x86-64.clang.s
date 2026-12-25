# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/digits.c
eight_plain:
    movsx   eax, byte ptr [rdi]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 1]
    lea     eax, [rcx + 2*rax]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 2]
    lea     eax, [rcx + 2*rax]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 3]
    lea     eax, [rcx + 2*rax]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 4]
    lea     eax, [rcx + 2*rax]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 5]
    lea     eax, [rcx + 2*rax]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 6]
    lea     eax, [rcx + 2*rax]
    lea     eax, [rax + 4*rax]
    movsx   ecx, byte ptr [rdi + 7]
    lea     eax, [rcx + 2*rax]
    add     eax, -533333328
    ret
