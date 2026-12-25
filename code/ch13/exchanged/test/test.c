#include <stdatomic.h>
#include "check.h"
extern int price, ready;
extern atomic_int price_a, ready_a;
void offer(int), offer_a(int), offer_r(int);

int main(void)
{
    for (int kilos = 0; kilos < 1000; kilos++) {
        ready = 0;
        offer(kilos);
        CHECK_SAME(price, kilos * 12 + 7, kilos);
        CHECK_SAME(ready, 1, kilos);
        ready_a = 0;
        offer_a(kilos);
        CHECK_SAME(price_a, kilos * 12 + 7, kilos);
        CHECK_SAME(ready_a, 1, kilos);
        ready_a = 0;
        offer_r(kilos);
        CHECK_SAME(price_a, kilos * 12 + 7, kilos);
        CHECK_SAME(ready_a, 1, kilos);
    }
    puts("ok");
}
