// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/parcel.c
is_heavy:
    cmp     w0, #20
    cset    w0, gt
    ret
