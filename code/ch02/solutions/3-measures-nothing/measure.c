/* Two things went wrong. Nobody read the result, so the compiler removed the
 * calls. If the result is used once, another problem shows up: the input is
 * the same in each round, so the compiler may compute the sum once, in front
 * of the loop.
 *
 * The line with __asm__ contains no instruction. It tells the compiler that
 * `sum` is read here and that any memory may be changed here. So the sum has
 * to be computed, and it has to be computed again in the next round.
 *
 * Common wrong answer: add up the results and print the total. This keeps one
 * call, and the compiler may multiply its result by the number of calls. */
#define _POSIX_C_SOURCE 200809L
#include <time.h>

static unsigned checksum(const unsigned *data, long count)
{
    unsigned sum = 1;
    for (long i = 0; i < count; i++)
        sum = sum * 31 + data[i];
    return sum;
}

static double now(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (double)t.tv_sec * 1e9 + (double)t.tv_nsec;
}

double time_of_checksum(const unsigned *data, long count, long calls)
{
    double start = now();
    for (long i = 0; i < calls; i++) {
        unsigned sum = checksum(data, count);
        __asm__ volatile("" : : "r"(sum) : "memory");
    }
    return now() - start;
}
