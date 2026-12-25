# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/table.cc
square:
    push    rbp
    push    rbx
    push    rax
    mov     rbx, qword ptr [rip + _ZL5ready.0]
    test    rbx, rbx
    jne     .LBB0_8
    mov     ebp, edi
    lea     rdi, [rip + _ZL4door]
    call    pthread_mutex_lock@PLT
    test    eax, eax
    jne     .LBB0_9
    mov     rbx, qword ptr [rip + _ZL5ready.0]
    test    rbx, rbx
    jne     .LBB0_7
    mov     edi, 400
    call    _Znwm@PLT
    mov     rbx, rax
    mov     eax, 4
.LBB0_5:
    lea     ecx, [rax - 4]
    imul    ecx, ecx
    mov     dword ptr [rbx + 4*rax - 16], ecx
    lea     ecx, [rax - 3]
    imul    ecx, ecx
    mov     dword ptr [rbx + 4*rax - 12], ecx
    lea     ecx, [rax - 2]
    imul    ecx, ecx
    mov     dword ptr [rbx + 4*rax - 8], ecx
    lea     ecx, [rax - 1]
    imul    ecx, ecx
    mov     dword ptr [rbx + 4*rax - 4], ecx
    mov     ecx, eax
    imul    ecx, eax
    mov     dword ptr [rbx + 4*rax], ecx
    add     rax, 5
    cmp     rax, 104
    jne     .LBB0_5
    lock    inc dword ptr [rip + _ZL11times_built]
    mov     qword ptr [rip + _ZL5ready.0], rbx
.LBB0_7:
    lea     rdi, [rip + _ZL4door]
    call    pthread_mutex_unlock@PLT
    mov     edi, ebp
.LBB0_8:
    movsxd  rax, edi
    mov     eax, dword ptr [rbx + 4*rax]
    add     rsp, 8
    pop     rbx
    pop     rbp
    ret
.LBB0_9:
    mov     edi, eax
    call    _ZSt20__throw_system_errori@PLT
    mov     rbx, rax
    lea     rdi, [rip + _ZL4door]
    call    pthread_mutex_unlock@PLT
    mov     rdi, rbx
    call    _Unwind_Resume@PLT
