// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/parcel.c
is_heavy:
    cmp     w0, 20
    cset    w0, gt
    ret
