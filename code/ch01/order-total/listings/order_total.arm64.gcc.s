// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/order.c
order_total:
    madd    w0, w0, w1, w2
    ret
