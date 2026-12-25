#include "bill.h"

// ANCHOR: both
/* The price of all orders. A heavy one costs a fee. */
int bill(const struct order *o, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += o[i].pieces * o[i].price + (o[i].grams > 2000 ? 590 : 0);
    return sum;
}

/* Count the heavy ones, and multiply once at the end. */
int bill_new(const struct order *o, int n)
{
    int sum = 0, heavy = 0;
    for (int i = 0; i < n; i++) {
        sum += o[i].pieces * o[i].price;
        heavy += o[i].grams > 2000;
    }
    return sum + heavy * 590;
}
// ANCHOR_END: both
