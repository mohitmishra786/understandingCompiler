# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/distance.c
value_of:
    mov     rax, qword ptr [rsp + 24]
    ret
