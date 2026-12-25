#include "check.h"
typedef int two(int, int);
two bill, bill_then, bill_rs, ref_bill;

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int item = (int)(check_input(i) % 1000000), shipping = random_below(1000);
        int want = ref_bill(item, shipping);
        CHECK_SAME(bill(item, shipping), want, item);
        CHECK_SAME(bill_then(item, shipping), want, item);
        CHECK_SAME(bill_rs(item, shipping), want, item);
    }
    puts("ok");
}
