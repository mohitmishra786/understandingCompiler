# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/table.cc
easy_square:
    push    rbx
    mov     ebx, edi
    movzx   eax, byte ptr [rip + _ZGVZL10easy_tablevE1t]
    test    al, al
    je      .LBB1_1
.LBB1_6:
    mov     rax, qword ptr [rip + _ZZL10easy_tablevE1t]
    movsxd  rcx, ebx
    mov     eax, dword ptr [rax + 4*rcx]
    pop     rbx
    ret
.LBB1_1:
    lea     rdi, [rip + _ZGVZL10easy_tablevE1t]
    call    __cxa_guard_acquire@PLT
    test    eax, eax
    je      .LBB1_6
    mov     edi, 400
    call    _Znwm@PLT
    mov     ecx, 4
.LBB1_4:
    lea     edx, [rcx - 4]
    imul    edx, edx
    mov     dword ptr [rax + 4*rcx - 16], edx
    lea     edx, [rcx - 3]
    imul    edx, edx
    mov     dword ptr [rax + 4*rcx - 12], edx
    lea     edx, [rcx - 2]
    imul    edx, edx
    mov     dword ptr [rax + 4*rcx - 8], edx
    lea     edx, [rcx - 1]
    imul    edx, edx
    mov     dword ptr [rax + 4*rcx - 4], edx
    mov     edx, ecx
    imul    edx, ecx
    mov     dword ptr [rax + 4*rcx], edx
    add     rcx, 5
    cmp     rcx, 104
    jne     .LBB1_4
    lock    inc dword ptr [rip + _ZL11times_built]
    mov     qword ptr [rip + _ZZL10easy_tablevE1t], rax
    lea     rdi, [rip + _ZGVZL10easy_tablevE1t]
    call    __cxa_guard_release@PLT
    jmp     .LBB1_6
    mov     rbx, rax
    lea     rdi, [rip + _ZGVZL10easy_tablevE1t]
    call    __cxa_guard_abort@PLT
    mov     rdi, rbx
    call    _Unwind_Resume@PLT
