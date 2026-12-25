/* Take the time of the same work 10,000 times, and count how often each time came. */
#include "../common/work.h"
enum { SAMPLES = 10000, BINS = 16 };

static double t[2][SAMPLES];
static int bin[2][BINS];

/* Sort the times, and count them in steps of one percent of the fastest. */
static void sample(double *x, int *count, void (*work)(int), int n)
{
    for (int i = -100; i < SAMPLES; i++) {
        double ns = once(work, n);
        if (i >= 0)
            x[i] = ns;
    }
    qsort(x, SAMPLES, sizeof *x, by_size);
    for (int i = 0; i < SAMPLES; i++) {
        int b = (int)((x[i] / x[0] - 1) * 100);
        count[b < BINS ? b : BINS - 1]++;
    }
}

int main(void)
{
    draw_map();
    sample(t[0], bin[0], steps, 5000);
    sample(t[1], bin[1], walk, 1000);
    printf("%-14s %8s %8s\n", "slower by", "chain", "walk");
    for (int b = 0; b < BINS; b++)
        printf("%2d%% %-10s %8d %8d\n", b, b == BINS - 1 ? "and more" : "", bin[0][b], bin[1][b]);
    static const struct { const char *name; int at; } rank[] = {
        {"fastest", 0}, {"median", SAMPLES / 2}, {"99% below", SAMPLES * 99 / 100}, {"slowest", SAMPLES - 1}};
    for (int i = 0; i < 4; i++)
        printf("%-14s %8.0f %8.0f\n", rank[i].name, t[0][rank[i].at], t[1][rank[i].at]);
}
