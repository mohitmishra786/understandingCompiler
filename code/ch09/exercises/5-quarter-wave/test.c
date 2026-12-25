#include <math.h>
#include "check.h"
int quarter(int step);

int main(void)
{
    for (int i = 0; i <= 64; i++) {
        int want = (int)(10000 * sin(i * 1.5707963267948966 / 64) + 0.5);
        CHECK_SAME(abs(quarter(i) - want) <= 1, 1, i);
    }
    return 0;
}
