// Clang 23.1.8, arm64-lse
// clang++ -std=c++20 -O2 -march=armv8.1-a -S cpp/score.cc
note_cpp:
    ldr     w9, [x0]
    cmp     w9, w1
    b.ge    .LBB0_4
    mov     w8, w9
.LBB0_2:
    cas     w8, w1, [x0]
    cmp     w8, w9
    b.eq    .LBB0_4
    cmp     w8, w1
    mov     w9, w8
    b.lt    .LBB0_2
.LBB0_4:
    ret
