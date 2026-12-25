#include "check.h"
int order_total(int, int, int), ref_order_total(int, int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int count = random_below(20001) - 10000, price = random_below(20001) - 10000;
        int shipping = random_below(1000);
        CHECK_SAME(order_total(count, price, shipping), ref_order_total(count, price, shipping), count);
    }
    puts("ok");
}
