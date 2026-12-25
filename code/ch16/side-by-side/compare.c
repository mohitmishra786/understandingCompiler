/* Compare two walks that differ by a known number of steps. */
#include "../common/work.h"
#include "c/interval.h"
#include <signal.h>
#include <unistd.h>
enum { PAIRS = 301, STEPS = 1000 };
static double ratio[PAIRS];

/* Another program that starts to use the same memory. */
static pid_t neighbor(void)
{
    pid_t child = fork();
    while (child == 0)
        walk(1000);
    return child;
}

// ANCHOR: blocks
/* First all of A, then all of B. */
static double blocks(int a, int b, int event)
{
    double x[2][PAIRS];
    pid_t child = 0;
    for (int i = 0; i < 2 * PAIRS; i++) {
        if (i == event)
            child = neighbor();
        x[i / PAIRS][i % PAIRS] = once(walk, i < PAIRS ? a : b);
    }
    if (child > 0)
        kill(child, SIGKILL);
    return median(x[1], PAIRS) / median(x[0], PAIRS);
}
// ANCHOR_END: blocks

// ANCHOR: pairs
/* B directly after A, or directly before it. */
static double pairs(int a, int b, int event)
{
    pid_t child = 0;
    for (int i = 0; i < PAIRS; i++) {
        if (2 * i == event)
            child = neighbor();
        double first = once(walk, i % 2 ? b : a);
        double second = once(walk, i % 2 ? a : b);
        ratio[i] = i % 2 ? first / second : second / first;
    }
    if (child > 0)
        kill(child, SIGKILL);
    return median(ratio, PAIRS);
}
// ANCHOR_END: pairs

int main(void)
{
    draw_map();
    pairs(STEPS, STEPS, -1);
    printf("A against A, and in the middle another program starts\n");
    printf("  first A, then B  %.4f\n", blocks(STEPS, STEPS, PAIRS & ~1));
    printf("  in pairs         %.4f\n", pairs(STEPS, STEPS, PAIRS & ~1));
    static const int more[] = {0, 5, 10, 20, 50};
    for (unsigned k = 0; k < sizeof more / sizeof *more; k++) {
        double m = pairs(STEPS, STEPS + more[k], -1);
        struct range r = interval(ratio, PAIRS);
        printf("%.1f%% more work: %.4f, 95%% from %.4f to %.4f\n", 100.0 * more[k] / STEPS, m, r.low, r.high);
    }
    int without = 0;
    for (int t = 0; t < 200; t++) {
        pairs(STEPS, STEPS, -1);
        struct range r = interval(ratio, PAIRS);
        without += r.low > 1 || r.high < 1;
    }
    printf("A against A, 200 times: %d intervals without 1\n", without);
}
