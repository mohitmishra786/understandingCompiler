# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel layout.c
area:
    lea     rax, [rsi+rsi*2]
    lea     rdx, [rdi+rax*8]
    movsxd  rax, DWORD PTR [rdx+4]
    movsxd  rdx, DWORD PTR [rdx+16]
    imul    rax, rdx
    ret
