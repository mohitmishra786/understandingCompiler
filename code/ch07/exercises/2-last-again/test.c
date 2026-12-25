#include "check.h"
int corrected(int);
static int calls;

int price(int item)
{
    calls += 100;
    return item * 3;
}

void correct(int *amount)
{
    calls += 1;
    if (*amount < 0)
        *amount = -*amount;
}

int main(void)
{
    for (int i = -5000; i < 5000; i++) {
        calls = 0;
        CHECK_SAME(corrected(i), 3 * (i < 0 ? -i : i), i);
        CHECK_SAME(calls, 101, i);
    }
    return 0;
}
