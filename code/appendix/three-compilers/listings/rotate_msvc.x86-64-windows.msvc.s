; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
rotate:
    ror     ecx, 25
    mov     eax, ecx
    ret     0
