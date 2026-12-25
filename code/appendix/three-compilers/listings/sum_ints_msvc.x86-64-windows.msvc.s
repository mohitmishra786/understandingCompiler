; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
sum_ints:
    sub     rsp, 8
    mov     r11d, edx
    xor     r10d, r10d
    mov     rdx, rcx
    test    r11d, r11d
    jle     LN28
    xor     eax, eax
    cmp     r11d, 8
    jb      SHORT LN25
    mov     r8d, r11d
    xorps   xmm2, xmm2
    and     r8d, -8
    xorps   xmm1, xmm1
LL4:
    movsxd  rcx, eax
    add     eax, 8
    movdqu  xmm0, XMMWORD PTR [rdx+rcx*4]
    paddd   xmm2, xmm0
    movdqu  xmm0, XMMWORD PTR [rdx+rcx*4+16]
    paddd   xmm1, xmm0
    cmp     eax, r8d
    jl      SHORT LL4
    paddd   xmm1, xmm2
    movdqa  xmm0, xmm1
    psrldq  xmm0, 8
    paddd   xmm1, xmm0
    movdqa  xmm0, xmm1
    psrldq  xmm0, 4
    paddd   xmm1, xmm0
    movd    r10d, xmm1
    cmp     eax, r11d
    jge     SHORT LN28
LN25:
    mov     ecx, r11d
    xor     r8d, r8d
    sub     ecx, eax
    xor     r9d, r9d
    cmp     ecx, 2
    jl      SHORT LN20
    mov     QWORD PTR [rsp], rbx
    lea     ebx, DWORD PTR [r11-1]
LL17:
    movsxd  rcx, eax
    add     eax, 2
    add     r8d, DWORD PTR [rdx+rcx*4]
    add     r9d, DWORD PTR [rdx+rcx*4+4]
    cmp     eax, ebx
    jl      SHORT LL17
    mov     rbx, QWORD PTR [rsp]
    cmp     eax, r11d
    jge     SHORT LN16
LN20:
    movsxd  rcx, eax
    add     r10d, DWORD PTR [rdx+rcx*4]
LN16:
    lea     eax, DWORD PTR [r9+r8]
    add     eax, r10d
    add     rsp, 8
    ret     0
LN28:
    mov     eax, r10d
    add     rsp, 8
    ret     0
