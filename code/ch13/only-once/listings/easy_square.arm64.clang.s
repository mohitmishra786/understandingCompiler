// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/table.cc
easy_square:
    stp     x29, x30, [sp, #-48]!
    str     x21, [sp, #16]
    stp     x20, x19, [sp, #32]
    mov     x29, sp
    adrp    x8, _ZGVZL10easy_tablevE1t
    add     x8, x8, :lo12:_ZGVZL10easy_tablevE1t
    mov     w19, w0
    ldarb   w8, [x8]
    adrp    x21, _ZZL10easy_tablevE1t
    tbz     w8, #0, .LBB1_2
.LBB1_1:
    ldr     x8, [x21, :lo12:_ZZL10easy_tablevE1t]
    ldr     x21, [sp, #16]
    ldr     w0, [x8, w19, sxtw #2]
    ldp     x20, x19, [sp, #32]
    ldp     x29, x30, [sp], #48
    ret
.LBB1_2:
    adrp    x0, _ZGVZL10easy_tablevE1t
    add     x0, x0, :lo12:_ZGVZL10easy_tablevE1t
    bl      __cxa_guard_acquire
    cbz     w0, .LBB1_1
    mov     w0, #400
    bl      _Znwm
    mov     x20, x0
    add     x8, x0, #8
    mov     w9, #3
.LBB1_5:
    sub     w10, w9, #3
    sub     w11, w9, #2
    sub     w12, w9, #1
    mul     w10, w10, w10
    mul     w11, w11, w11
    mul     w12, w12, w12
    mul     w13, w9, w9
    add     x9, x9, #4
    cmp     x9, #103
    stp     w10, w11, [x8, #-8]
    stp     w12, w13, [x8], #16
    b.ne    .LBB1_5
    adrp    x1, _ZL11times_built
    add     x1, x1, :lo12:_ZL11times_built
    mov     w0, #1
    bl      __aarch64_ldadd4_acq_rel
    adrp    x0, _ZGVZL10easy_tablevE1t
    add     x0, x0, :lo12:_ZGVZL10easy_tablevE1t
    str     x20, [x21, :lo12:_ZZL10easy_tablevE1t]
    bl      __cxa_guard_release
    b       .LBB1_1
    mov     x19, x0
    adrp    x0, _ZGVZL10easy_tablevE1t
    add     x0, x0, :lo12:_ZGVZL10easy_tablevE1t
    bl      __cxa_guard_abort
    mov     x0, x19
    bl      _Unwind_Resume
