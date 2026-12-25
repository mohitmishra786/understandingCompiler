; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
to_hundred:
    push    rbx
    push    rsi
    push    rdi
    xor     ecx, ecx
    xor     edx, edx
    xor     r8d, r8d
    mov     eax, 1
    xor     r9d, r9d
LL4:
    mov     ebx, edx
    mov     edi, r8d
    mov     esi, r9d
    add     r8d, 2
    inc     r9d
    add     edx, 3
    add     r9d, eax
    add     r8d, eax
    add     edx, eax
    mov     r11d, ecx
    add     ecx, eax
    mov     r10d, eax
    add     eax, 4
    cmp     eax, 100
    jbe     SHORT LL4
    lea     ecx, DWORD PTR [rdi+rsi]
    lea     eax, DWORD PTR [r10*4+6]
    add     ecx, ebx
    add     eax, r11d
    add     eax, ecx
    pop     rdi
    pop     rsi
    pop     rbx
    ret     0
