#include "check.h"
#include "../c/sums.h"
long ref_sum_list(const struct node *), ref_sum_array(const long *, long);

int main(void)
{
    static struct node nodes[100];
    static long x[100];
    for (int round = 0; round < 20000; round++) {
        int n = random_below(101);
        long want = 0;
        for (int i = 0; i < n; i++) {
            x[i] = nodes[i].value = (long)(random_u64() >> 8);
            nodes[i].next = i ? &nodes[i - 1] : 0;
            want += x[i];
        }
        const struct node *first = n ? &nodes[n - 1] : 0;
        CHECK_SAME(sum_list(first), want, n);
        CHECK_SAME(ref_sum_list(first), want, n);
        CHECK_SAME(sum_array(x, n), want, n);
        CHECK_SAME(ref_sum_array(x, n), want, n);
    }
    puts("ok");
}
