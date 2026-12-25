/* The price of a parcel. Nobody told the compiler that heavy, far and insured ones are rare. */
#include <stdio.h>

struct parcel { int grams, km, value; };

// ANCHOR: price
__attribute__((noinline)) int price(const struct parcel *p)
{
    int cents = 490;
    if (p->grams > 20000) { /* rare */
        cents += p->grams / 1000 * 35;
        cents += p->grams > 31500 ? 2000 : 0;
    }
    if (p->km > 900) { /* rare */
        cents += p->km / 100 * 12;
        cents -= p->km % 100 ? 0 : 5;
    }
    if (p->value > 50000) /* rare */
        cents += p->value / 200;
    return cents;
}
// ANCHOR_END: price

int main(void)
{
    static struct parcel p[1000];
    for (int i = 0; i < 1000; i++)
        p[i] = (struct parcel){i * 37 % 20400, i * 13 % 910, i * 101 % 50500};
    long sum = 0;
    for (int round = 0; round < 100000; round++)
        for (int i = 0; i < 1000; i++)
            sum += price(&p[i]);
    printf("%ld\n", sum);
}
