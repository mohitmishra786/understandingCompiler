// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/order.c
order_total:
    madd    w0, w1, w0, w2
    ret
