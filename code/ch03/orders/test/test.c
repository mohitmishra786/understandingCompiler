#include "check.h"
struct order { long id; int cents; int paid; };
long open_cents(const struct order *, long), ref_open_cents(const struct order *, long);
long open_cents_rs(const struct order *, long), id_of_rs(const struct order *);
int cents_of(const struct order *, long);

int main(void)
{
    static struct order a[100];
    for (int round = 0; round < 20000; round++) {
        long n = random_below(101);
        for (int i = 0; i < 100; i++)
            a[i] = (struct order){i, (int)random_u32(), random_below(2)};
        long want = ref_open_cents(a, n);
        CHECK_SAME(open_cents(a, n), want, n);
        CHECK_SAME(open_cents_rs(a, n), want, n);
        int i = random_below(100);
        CHECK_SAME(cents_of(a, i), a[i].cents, i);
        CHECK_SAME(id_of_rs(&a[i]), i, i);
    }
    puts("ok");
}
