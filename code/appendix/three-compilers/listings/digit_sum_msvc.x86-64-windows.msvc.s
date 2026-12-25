; MSVC 19.52.37032, x86-64-windows
; cl /c /std:c17 /O2 /FA c/questions.c
digit_sum:
    push    rdi
    sub     rsp, 32
    mov     edi, ecx
    cmp     ecx, 10
    jge     SHORT LN3
    mov     eax, ecx
    add     rsp, 32
    pop     rdi
    ret     0
LN3:
    mov     eax, -858993459
    mov     QWORD PTR [rsp+48], rbx
    mul     edi
    mov     ebx, edx
    shr     ebx, 3
    mov     ecx, ebx
    call    digit_sum
    lea     ecx, DWORD PTR [rbx+rbx*4]
    mov     rbx, QWORD PTR [rsp+48]
    add     ecx, ecx
    sub     edi, ecx
    add     eax, edi
    add     rsp, 32
    pop     rdi
    ret     0
