// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/table.cc
square:
    stp     x29, x30, [sp, #-48]!
    str     x21, [sp, #16]
    stp     x20, x19, [sp, #32]
    mov     x29, sp
    adrp    x21, _ZL5ready.0
    add     x21, x21, :lo12:_ZL5ready.0
    ldar    x19, [x21]
    cbnz    x19, .LBB0_8
    mov     w20, w0
    adrp    x0, _ZL4door
    add     x0, x0, :lo12:_ZL4door
    bl      pthread_mutex_lock
    cbnz    w0, .LBB0_9
    adrp    x8, _ZL5ready.0
    ldr     x19, [x8, :lo12:_ZL5ready.0]
    cbnz    x19, .LBB0_7
    mov     w0, #400
    bl      _Znwm
    mov     x19, x0
    add     x8, x0, #8
    mov     w9, #3
.LBB0_5:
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
    b.ne    .LBB0_5
    adrp    x1, _ZL11times_built
    add     x1, x1, :lo12:_ZL11times_built
    mov     w0, #1
    bl      __aarch64_ldadd4_acq_rel
    stlr    x19, [x21]
.LBB0_7:
    adrp    x0, _ZL4door
    add     x0, x0, :lo12:_ZL4door
    bl      pthread_mutex_unlock
    mov     w0, w20
.LBB0_8:
    ldr     w0, [x19, w0, sxtw #2]
    ldp     x20, x19, [sp, #32]
    ldr     x21, [sp, #16]
    ldp     x29, x30, [sp], #48
    ret
.LBB0_9:
    bl      _ZSt20__throw_system_errori
    mov     x19, x0
    adrp    x0, _ZL4door
    add     x0, x0, :lo12:_ZL4door
    bl      pthread_mutex_unlock
    mov     x0, x19
    bl      _Unwind_Resume
