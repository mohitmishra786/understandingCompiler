; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
paid_twice:
    mov     r8d, DWORD PTR [rcx]
    mov     DWORD PTR [rdx], 0
    mov     eax, DWORD PTR [rcx]
    add     eax, r8d
    ret     0
