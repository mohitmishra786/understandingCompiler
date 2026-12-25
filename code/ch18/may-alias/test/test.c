#include "check.h"
struct shop { int price, sold; };
int bill(const int *, int *), bill_mean(const int *, double *), bill_shop(struct shop *);

int main(void)
{
    int price = 20, sold = 0;
    double mean = 0;
    struct shop s = {30, 0};
    CHECK_SAME(bill(&price, &sold), 40, 0);
    CHECK_SAME(bill(&price, &price), 21, 1); /* the case that forbids the shortcut */
    price = 20;
    CHECK_SAME(bill_mean(&price, &mean), 40, 2);
    CHECK_SAME(bill_shop(&s), 60, 3);
    CHECK_SAME(sold + (int)mean + s.sold, 3, 4);
    puts("ok");
}
