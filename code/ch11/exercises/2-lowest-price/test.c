#include "check.h"
int lowest(const int *price, int n);

int main(void)
{
    for (int round = 0; round < 10000; round++) {
        int price[40], n = 4 + round % 10 * 4, want = INT_MAX;
        for (int i = 0; i < 40; i++)
            price[i] = (int)random_u32();
        for (int i = 0; i < n; i++)
            want = price[i] < want ? price[i] : want;
        CHECK_SAME(lowest(price, n), want, n);
    }
    return 0;
}
