#include "check.h"
int length(int, int), ref_length(int, int), length_rs(int, int);
int distinct_heap(const unsigned char *, long), ref_distinct_heap(const unsigned char *, long);
int distinct_stack(const unsigned char *, long), ref_distinct_stack(const unsigned char *, long);

int main(void)
{
    unsigned char x[300];
    for (int i = 0; i < 20000; i++) {
        int from = (int)(random_u32() >> 2), to = (int)(random_u32() >> 2);
        CHECK_SAME(length(from, to), to - from, from);
        CHECK_SAME(ref_length(from, to), to - from, from);
        CHECK_SAME(length_rs(from, to), to - from, from);
        long n = random_below(300);
        for (int k = 0; k < 300; k++)
            x[k] = (unsigned char)random_u32();
        int want = ref_distinct_stack(x, n);
        CHECK_SAME(distinct_heap(x, n), want, n);
        CHECK_SAME(ref_distinct_heap(x, n), want, n);
        CHECK_SAME(distinct_stack(x, n), want, n);
    }
    puts("ok");
}
