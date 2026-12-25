; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/calls.c
call_five:
    sub     rsp, 56
    mov     edx, 2
    mov     DWORD PTR [rsp+32], 5
    mov     r9d, 4
    mov     r8d, 3
    call    five
    inc     eax
    add     rsp, 56
    ret     0
