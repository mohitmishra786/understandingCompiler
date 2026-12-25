# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fPIC -S -masm=intel c/total.c
total_inside:
    lea     eax, [rsi+rsi*8]
    lea     edx, [rsi+rax*2]
    movsxd  rax, edx
    sar     edx, 31
    imul    rax, rax, 1374389535
    sar     rax, 37
    sub     eax, edx
    lea     edx, [rdi+rdi*8]
    lea     ecx, [rdi+rdx*2]
    movsxd  rdx, ecx
    sar     ecx, 31
    imul    rdx, rdx, 1374389535
    sar     rdx, 37
    sub     edx, ecx
    add     eax, edx
    ret
