#include "check.h"
typedef int one(int);
one next_price, price_and_tax, corrected, ref_next_price, ref_price_and_tax, ref_corrected;
one price, ref_price;
int *new_box(int);
int boxed_price(int *), unboxed_price(int *);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        int x = (int)(check_input(i) >> 1);
        CHECK_SAME(price(x), ref_price(x), x);
        CHECK_SAME(next_price(x - 1), ref_next_price(x - 1), x);
        CHECK_SAME(price_and_tax(x), ref_price_and_tax(x), x);
        CHECK_SAME(corrected(x), ref_corrected(x), x);
        CHECK_SAME(corrected(-x), ref_corrected(-x), x);
        CHECK_SAME(boxed_price(new_box(x)), ref_price(x), x);
        CHECK_SAME(unboxed_price(new_box(x)), ref_price(x), x);
    }
    puts("ok");
}
