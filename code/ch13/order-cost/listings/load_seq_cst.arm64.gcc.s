// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/store.c
load_seq_cst:
    ldar    w0, [x0]
    ret
