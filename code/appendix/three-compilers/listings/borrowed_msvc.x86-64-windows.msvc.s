; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
borrowed:
    mov     QWORD PTR [rsp+8], rbx
    push    rdi
    sub     rsp, 32
    mov     edi, ecx
    mov     ecx, 4
    call    malloc
    lea     ebx, DWORD PTR [rdi+rdi]
    test    rax, rax
    je      SHORT LN5
    mov     rcx, rax
    mov     DWORD PTR [rax], edi
    call    free
LN5:
    mov     eax, ebx
    mov     rbx, QWORD PTR [rsp+48]
    add     rsp, 32
    pop     rdi
    ret     0
