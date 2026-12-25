// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/store.c
store_seq_cst:
    stlr    w1, [x0]
    ret
