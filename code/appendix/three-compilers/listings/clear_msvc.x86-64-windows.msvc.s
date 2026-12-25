; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
clear:
    test    edx, edx
    jle     SHORT LN3
    movsxd  r8, edx
    xor     edx, edx
    shl     r8, 2
    jmp     memset
LN3:
    ret     0
