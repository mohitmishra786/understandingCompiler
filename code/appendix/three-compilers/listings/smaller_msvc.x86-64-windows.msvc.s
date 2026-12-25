; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
smaller:
    cmp     ecx, edx
    cmovl   edx, ecx
    mov     eax, edx
    ret     0
