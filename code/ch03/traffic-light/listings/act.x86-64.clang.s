# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/light.c
act:
    cmp     edi, 4
    ja      .LBB1_7
    mov     eax, edi
    lea     rcx, [rip + .LJTI1_0]
    movsxd  rax, dword ptr [rcx + 4*rax]
    add     rax, rcx
    jmp     rax
.LBB1_2:
    jmp     stop@PLT
.LBB1_6:
    jmp     call_service@PLT
.LBB1_4:
    jmp     drive@PLT
.LBB1_5:
    jmp     brake@PLT
.LBB1_3:
    jmp     get_ready@PLT
.LBB1_7:
    ret
.LJTI1_0:
    .long   .LBB1_2-.LJTI1_0
    .long   .LBB1_3-.LJTI1_0
    .long   .LBB1_4-.LJTI1_0
    .long   .LBB1_5-.LJTI1_0
    .long   .LBB1_6-.LJTI1_0
