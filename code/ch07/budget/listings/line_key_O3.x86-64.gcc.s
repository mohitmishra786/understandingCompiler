# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/budget.c
line_key:
    imul    eax, DWORD PTR [rdi], -1640531535
    xor     eax, 1
    rol     eax, 13
    lea     eax, [rax-430675100+rax*4]
    mov     edx, eax
    shr     edx, 16
    xor     eax, edx
    imul    edx, DWORD PTR [rdi+4], -1640531535
    imul    eax, eax, -2048144789
    xor     edx, eax
    shr     eax, 13
    xor     eax, edx
    rol     eax, 13
    lea     eax, [rax-430675100+rax*4]
    mov     edx, eax
    shr     edx, 16
    xor     eax, edx
    imul    edx, DWORD PTR [rdi+8], -1640531535
    imul    eax, eax, -2048144789
    xor     edx, eax
    shr     eax, 13
    xor     eax, edx
    rol     eax, 13
    lea     edx, [rax-430675100+rax*4]
    mov     eax, edx
    shr     eax, 16
    xor     edx, eax
    imul    eax, DWORD PTR [rsi], -1640531535
    imul    edx, edx, -2048144789
    xor     eax, 1
    rol     eax, 13
    lea     eax, [rax-430675100+rax*4]
    mov     ecx, eax
    shr     ecx, 16
    xor     eax, ecx
    imul    ecx, DWORD PTR [rsi+4], -1640531535
    imul    eax, eax, -2048144789
    xor     ecx, eax
    shr     eax, 13
    xor     eax, ecx
    rol     eax, 13
    lea     eax, [rax-430675100+rax*4]
    mov     ecx, eax
    shr     ecx, 16
    xor     eax, ecx
    imul    ecx, DWORD PTR [rsi+8], -1640531535
    imul    eax, eax, -2048144789
    xor     ecx, eax
    shr     eax, 13
    xor     eax, ecx
    rol     eax, 13
    lea     ecx, [rax-430675100+rax*4]
    mov     eax, ecx
    shr     eax, 16
    xor     ecx, eax
    imul    ecx, ecx, -2048144789
    mov     eax, ecx
    shr     eax, 13
    xor     eax, ecx
    mov     ecx, edx
    shr     eax
    shr     ecx, 13
    xor     eax, ecx
    xor     eax, edx
    ret
