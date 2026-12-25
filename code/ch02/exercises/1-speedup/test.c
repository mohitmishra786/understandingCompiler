#include "check.h"
#include <math.h>
double speedup(double, double);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        double share = random_below(1001) / 1000.0, factor = 1 + random_below(1000) / 10.0;
        double old_time = 1000, touched = old_time * share, rest = old_time - touched;
        double want = old_time / (rest + touched / factor), got = speedup(share, factor);
        if (fabs(got - want) > 1e-9 * want) {
            printf("share %g, factor %g: got %g, expected %g\n", share, factor, got, want);
            return 1;
        }
    }
    return 0;
}
