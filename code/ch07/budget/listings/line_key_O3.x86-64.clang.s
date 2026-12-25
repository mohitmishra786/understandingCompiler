# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/budget.c
line_key:
    imul    eax, dword ptr [rdi], -1640531535
    xor     eax, 1
    rol     eax, 13
    lea     eax, [rax + 4*rax]
    add     eax, -430675100
    mov     ecx, eax
    shr     ecx, 16
    xor     ecx, eax
    imul    eax, ecx, -2048144789
    imul    ecx, dword ptr [rdi + 4], -1640531535
    xor     ecx, eax
    shr     eax, 13
    xor     eax, ecx
    rol     eax, 13
    lea     eax, [rax + 4*rax]
    add     eax, -430675100
    mov     ecx, eax
    shr     ecx, 16
    xor     ecx, eax
    imul    eax, ecx, -2048144789
    imul    ecx, dword ptr [rdi + 8], -1640531535
    xor     ecx, eax
    shr     eax, 13
    xor     eax, ecx
    rol     eax, 13
    lea     eax, [rax + 4*rax]
    add     eax, -430675100
    mov     ecx, eax
    shr     ecx, 16
    xor     ecx, eax
    imul    ecx, ecx, -2048144789
    imul    eax, dword ptr [rsi], -1640531535
    xor     eax, 1
    rol     eax, 13
    lea     eax, [rax + 4*rax]
    add     eax, -430675100
    mov     edx, eax
    shr     edx, 16
    xor     edx, eax
    imul    eax, dword ptr [rsi + 4], -1640531535
    imul    edx, edx, -2048144789
    xor     eax, edx
    shr     edx, 13
    xor     edx, eax
    rol     edx, 13
    lea     eax, [rdx + 4*rdx]
    add     eax, -430675100
    mov     edx, eax
    shr     edx, 16
    xor     edx, eax
    imul    eax, dword ptr [rsi + 8], -1640531535
    imul    edx, edx, -2048144789
    xor     eax, edx
    shr     edx, 13
    xor     edx, eax
    rol     edx, 13
    lea     eax, [rdx + 4*rdx]
    add     eax, -430675100
    mov     edx, eax
    shr     edx, 16
    xor     edx, eax
    imul    edx, edx, -2048144789
    mov     eax, edx
    shr     eax, 14
    xor     eax, ecx
    shr     ecx, 13
    shr     edx
    xor     edx, ecx
    xor     eax, edx
    ret
