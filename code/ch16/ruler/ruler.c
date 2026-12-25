/* A chain of steps as a ruler for the frequency. Its number of cycles never changes, so if
 * it takes longer, the cycles are longer. Run 1, 2 and 4 copies at once.
 * Usage: ruler [SECONDS] */
#include "../common/work.h"
#include <sys/wait.h>
#include <unistd.h>
enum { STEPS = 100000 };

/* Nanoseconds for one step: the median of 101 measurements. */
static double step_time(void)
{
    double t[101];
    for (int i = 0; i < 101; i++)
        t[i] = once(steps, STEPS) / STEPS;
    return median(t, 101);
}

static void copy(int number, int seconds)
{
    double start = now(), first = step_time();
    while (now() - start < seconds * 1e9)
        steps(STEPS);
    printf("  copy %d: %.3f ns at the start, %.3f ns after %d s\n", number, first, step_time(), seconds);
}

int main(int argc, char **argv)
{
    int seconds = argc > 1 ? atoi(argv[1]) : 3;
    for (int copies = 1; copies <= 4; copies *= 2) {
        printf("%d at once\n", copies);
        fflush(stdout);
        for (int i = 0; i < copies; i++)
            if (fork() == 0) {
                copy(i + 1, seconds);
                return 0;
            }
        while (wait(NULL) > 0)
            ;
    }
}
