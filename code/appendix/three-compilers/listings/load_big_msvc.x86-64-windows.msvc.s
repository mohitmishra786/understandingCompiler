; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
load_big:
    movzx   edx, BYTE PTR [rcx+1]
    movzx   eax, BYTE PTR [rcx]
    shl     eax, 8
    or      eax, edx
    movzx   edx, BYTE PTR [rcx+2]
    movzx   ecx, BYTE PTR [rcx+3]
    shl     eax, 8
    or      eax, edx
    shl     eax, 8
    or      eax, ecx
    ret     0
