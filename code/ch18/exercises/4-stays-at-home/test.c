#include "check.h"
int width(const int *x, int n);

int main(void)
{
    int x[30];
    for (int t = 0; t < 100000; t++) {
        int n = 1 + random_below(30), low = 1000, high = -1000;
        for (int i = 0; i < n; i++) {
            x[i] = random_below(2000) - 1000;
            low = x[i] < low ? x[i] : low;
            high = x[i] > high ? x[i] : high;
        }
        CHECK_SAME(width(x, n), high - low, t);
    }
    puts("ok");
}
