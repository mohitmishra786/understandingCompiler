#include <math.h>
#include "check.h"
float mean(const float *, int);

int main(void)
{
    float x[100];
    int sum = 0;
    for (int i = 0; i < 100; i++) {
        int v = random_below(1000);
        x[i] = (float)v;
        sum += v;
    }
    CHECK_SAME(mean(x, 100) * 100 + 0.5f, sum, 2);
    x[7] = NAN;
    CHECK_SAME(isnan(mean(x, 100)), 0, 3);
    puts("ok");
}
