; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
up_to:
    xor     r8d, r8d
    xor     r9d, r9d
    mov     edx, 1
    cmp     ecx, 2
    jl      SHORT $LC11@up_to
    lea     eax, DWORD PTR [rcx-1]
LL12:
    inc     r9d
    add     r8d, edx
    add     r9d, edx
    add     edx, 2
    cmp     edx, eax
    jle     SHORT LL12
$LC11@up_to:
    xor     eax, eax
    cmp     edx, ecx
    cmovg   edx, eax
    lea     eax, DWORD PTR [r9+r8]
    add     eax, edx
    ret     0
