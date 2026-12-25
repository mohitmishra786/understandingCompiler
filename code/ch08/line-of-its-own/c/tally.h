// ANCHOR: tally
struct tally {
    long kinds[4]; /* 32 bytes */
};

struct own_line {
    _Alignas(64) struct tally tally;
};
// ANCHOR_END: tally
void count_kinds(struct tally *t, const unsigned char *x, long n);
