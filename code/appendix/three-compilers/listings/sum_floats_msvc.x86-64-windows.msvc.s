; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
sum_floats:
    xor     r8d, r8d
    xorps   xmm0, xmm0
    cmp     edx, 4
    jl      SHORT $LC13@sum_floats
    lea     r9d, DWORD PTR [rdx-3]
LL14:
    movsxd  rax, r8d
    add     r8d, 4
    addss   xmm0, DWORD PTR [rcx+rax*4]
    addss   xmm0, DWORD PTR [rcx+rax*4+4]
    addss   xmm0, DWORD PTR [rcx+rax*4+8]
    addss   xmm0, DWORD PTR [rcx+rax*4+12]
    cmp     r8d, r9d
    jl      SHORT LL14
$LC13@sum_floats:
    cmp     r8d, edx
    jge     SHORT LN21
$LC9@sum_floats:
    movsxd  rax, r8d
    inc     r8d
    addss   xmm0, DWORD PTR [rcx+rax*4]
    cmp     r8d, edx
    jl      SHORT $LC9@sum_floats
LN21:
    ret     0
