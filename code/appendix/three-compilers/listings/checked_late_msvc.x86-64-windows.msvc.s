; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
checked_late:
    mov     eax, DWORD PTR [rcx]
    test    rcx, rcx
    mov     edx, -1
    cmove   eax, edx
    ret     0
