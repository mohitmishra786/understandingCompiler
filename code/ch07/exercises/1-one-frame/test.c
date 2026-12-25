#include "check.h"
float total(const float *, int);

int main(void)
{
    float x[60];
    for (int i = 0; i < 20000; i++) {
        int n = random_below(61), want = 0;
        for (int k = 0; k < n; k++) {
            int v = random_below(2001) - 1000;
            x[k] = (float)v;
            want += v;
        }
        CHECK_SAME(total(x, n), want, n);
    }
    return 0;
}
