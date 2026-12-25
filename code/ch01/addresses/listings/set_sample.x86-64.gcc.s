# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/addresses.c
set_sample:
    movsxd  rax, esi
    mov     DWORD PTR [rdi], esi
    mov     QWORD PTR [rdi+8], rax
    mov     WORD PTR [rdi+16], si
    mov     BYTE PTR [rdi+18], sil
    ret
