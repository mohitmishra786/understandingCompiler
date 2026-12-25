; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
gcd:
    mov     r8d, edx
    mov     eax, ecx
    test    edx, edx
    je      SHORT LN4
    cdq
    mov     ecx, r8d
    idiv    r8d
    jmp     gcd
LN4:
    ret     0
