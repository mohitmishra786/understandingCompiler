; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
is_larger:
    xor     eax, eax
    lea     edx, DWORD PTR [rcx+1]
    cmp     edx, ecx
    setg    al
    ret     0
