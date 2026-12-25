// GCC 16.2.0, arm64-lse
// g++ -std=c++20 -O2 -march=armv8.1-a -S cpp/score.cc
note_cpp:
    ldr     w2, [x0]
.L3:
    cmp     w1, w2
    ble     .L1
    mov     w3, w2
    cas     w3, w1, [x0]
    cmp     w3, w2
    mov     w2, w3
    bne     .L3
.L1:
    ret
