#include "check.h"
struct order { int pieces, price, grams; };
int bill(const struct order *, int), bill_new(const struct order *, int), ref_bill(const struct order *, int);

int main(void)
{
    static struct order o[100];
    for (int t = 0; t < 10000; t++) {
        int n = random_below(101);
        for (int i = 0; i < n; i++)
            o[i] = (struct order){random_below(20), random_below(5000), random_below(4000)};
        CHECK_SAME(bill(o, n), ref_bill(o, n), t);
        CHECK_SAME(bill_new(o, n), ref_bill(o, n), t);
    }
    puts("ok");
}
