/* Exercise 3: this function should return the time of `calls` calls of
 * checksum in nanoseconds. It reports almost 0 for any number of calls. Look
 * at the assembly, find out why, and repair the measurement. Leave checksum
 * as it is. */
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
    for (long i = 0; i < calls; i++)
        checksum(data, count);
    return now() - start;
}
