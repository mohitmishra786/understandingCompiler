/* Two versions, and the second one does 2% more work. How often does the right one win if
 * each is measured n times? Take many times once, and draw from them again and again. */
#include "../common/work.h"
enum { POOL = 20000, STEPS = 1000, TRIES = 4000 };
static double pool[2][POOL];

// ANCHOR: draw
/* The median of n times, taken at random from the pool. */
static double draw(const double *from, int n)
{
    static double x[1000];
    for (int i = 0; i < n; i++)
        x[i] = from[random() % POOL];
    return median(x, n);
}
// ANCHOR_END: draw

static double lowest(const double *from, int n)
{
    double low = from[random() % POOL];
    for (int i = 1; i < n; i++) {
        double x = from[random() % POOL];
        low = x < low ? x : low;
    }
    return low;
}

/* How many of each pool fall into each percent around the first median? */
static void overlap(double middle)
{
    enum { FROM = -6, BINS = 20 };
    static int count[2][BINS];
    for (int v = 0; v < 2; v++)
        for (int i = 0; i < POOL; i++) {
            int b = (int)((pool[v][i] / middle - 1) * 100 - FROM);
            count[v][b < 0 ? 0 : b < BINS ? b : BINS - 1]++;
        }
    for (int b = 0; b < BINS; b++)
        printf("%+4d%% %8d %8d\n", b + FROM, count[0][b], count[1][b]);
}

int main(int argc, char **argv)
{
    (void)argv;
    draw_map();
    for (int i = 0; i < POOL; i++)
        for (int v = 0; v < 2; v++)
            pool[v][i] = once(walk, v ? STEPS * 51 / 50 : STEPS);
    printf("medians of the pools: %.0f and %.0f ns\n", median(pool[0], POOL), median(pool[1], POOL));
    if (argc > 1) {
        overlap(median(pool[0], POOL));
        return 0;
    }
    printf("%8s %14s %14s %20s\n", "samples", "median right", "minimum right", "95% of the ratios");
    static double ratio[TRIES];
    static const int sizes[] = {1, 3, 5, 11, 31, 101, 301};
    for (unsigned k = 0; k < sizeof sizes / sizeof *sizes; k++) {
        int n = sizes[k], right = 0, low = 0;
        for (int t = 0; t < TRIES; t++) {
            ratio[t] = draw(pool[1], n) / draw(pool[0], n);
            right += ratio[t] > 1;
            low += lowest(pool[1], n) > lowest(pool[0], n);
        }
        qsort(ratio, TRIES, sizeof *ratio, by_size);
        printf("%8d %13.1f%% %13.1f%% %10.3f to %.3f\n", n, 100.0 * right / TRIES, 100.0 * low / TRIES,
               ratio[TRIES / 40], ratio[TRIES - 1 - TRIES / 40]);
    }
}
