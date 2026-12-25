// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/store.c
load_seq_cst:
    ldar    w0, [x0]
    ret
