; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/add.c
add:
    lea     eax, DWORD PTR [rcx+rdx]
    ret     0
