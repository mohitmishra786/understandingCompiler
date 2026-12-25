# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O --edition=2021 -C panic=abort \
#   -C llvm-args=-x86-asm-syntax=intel rust/area.rs
area:
    movzx   eax, byte ptr [rdi + 20]
    lea     rcx, [rip + .LJTI1_0]
    movsxd  rax, dword ptr [rcx + 4*rax]
    add     rax, rcx
    jmp     rax
.LBB1_4:
    mov     rax, qword ptr [rdi]
    mov     qword ptr [rdi + 8], rax
    mov     qword ptr [rdi + 24], rax
    mov     ecx, dword ptr [rax + 4]
    cmp     byte ptr [rax], 0
    mov     dword ptr [rax], 0
    jne     .LBB1_9
.LBB1_6:
    mov     byte ptr [rdi + 20], 3
    mov     eax, 1
    ret
.LBB1_1:
    mov     rax, qword ptr [rdi + 24]
    mov     edx, dword ptr [rax + 4]
    cmp     byte ptr [rax], 0
    mov     dword ptr [rax], 0
    je      .LBB1_11
.LBB1_12:
    imul    edx, dword ptr [rdi + 16]
    mov     byte ptr [rdi + 20], 1
    xor     eax, eax
    ret
.LBB1_2:
    mov     rax, qword ptr [rdi + 24]
    mov     ecx, dword ptr [rax + 4]
    cmp     byte ptr [rax], 0
    mov     dword ptr [rax], 0
    je      .LBB1_6
.LBB1_9:
    mov     dword ptr [rdi + 16], ecx
    mov     rax, qword ptr [rdi + 8]
    mov     qword ptr [rdi + 24], rax
    mov     edx, dword ptr [rax + 4]
    cmp     byte ptr [rax], 0
    mov     dword ptr [rax], 0
    jne     .LBB1_12
.LBB1_11:
    mov     byte ptr [rdi + 20], 4
    mov     eax, 1
    ret
.LBB1_8:
    push    rax
    lea     rdi, [rip + .Lanon.1]
    call    qword ptr [rip + panic_const_async_fn_resumed@GOTPCREL]
.LBB1_3:
    ud2
.LJTI1_0:
    .long   .LBB1_4-.LJTI1_0
    .long   .LBB1_8-.LJTI1_0
    .long   .LBB1_3-.LJTI1_0
    .long   .LBB1_2-.LJTI1_0
    .long   .LBB1_1-.LJTI1_0
.Lanon.1:
    .quad   .Lanon.0
