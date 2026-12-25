; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
seventh:
    mov     eax, -1840700269
    imul    ecx
    add     edx, ecx
    sar     edx, 2
    mov     eax, edx
    shr     eax, 31
    add     eax, edx
    ret     0
