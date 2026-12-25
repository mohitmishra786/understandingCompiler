#include "check.h"
int mean(const int *, int);

int main(void)
{
    int x[20] = {0}, sum = 0;
    for (int n = 0; n < 20; n++) {
        CHECK_SAME(mean(x, n), n ? sum / n : 0, n);
        x[n] = random_below(1000), sum += x[n];
    }
    return 0;
}
