/* Exercise 3: the program is built with -ffast-math, and this cannot be changed.
 * With this flag the compiler may assume that there is no NAN. So the question below
 * is always answered with no. Ask in another way. */
#include <math.h>

int broken(const float *reading, int n)
{
    int count = 0;
    for (int i = 0; i < n; i++)
        count += isnan(reading[i]) != 0;
    return count;
}
