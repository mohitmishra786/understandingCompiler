#include "check.h"
void shares(const int *speed, int cores, int pieces, int *share);

/* Can the cores finish all pieces in a / b seconds? */
static int enough(const int *speed, int cores, int pieces, long a, long b)
{
    long done = 0;
    for (int i = 0; i < cores; i++)
        done += speed[i] * a / b;
    return done >= pieces;
}

int main(void)
{
    for (int t = 0; t < 20000; t++) {
        int speed[8], share[8], cores = 1 + random_below(8), pieces = 1 + random_below(200), sum = 0, last = 0;
        for (int i = 0; i < cores; i++)
            speed[i] = 1 + random_below(9);
        shares(speed, cores, pieces, share);
        for (int i = 0; i < cores; i++) {
            sum += share[i];
            if (share[i] * speed[last] > share[last] * speed[i])
                last = i;
        }
        CHECK_SAME(sum, pieces, t);
        /* A little less time than the last core needs must not be enough. */
        if (enough(speed, cores, pieces, share[last] * 1000L - 1, speed[last] * 1000L)) {
            printf("input %d: core %d needs %d/%d seconds, and less is possible\n", t, last, share[last], speed[last]);
            return 1;
        }
    }
    puts("ok");
}
