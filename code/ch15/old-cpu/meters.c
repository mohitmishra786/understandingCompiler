/* Count the readings of 1,000 meters that are above 500. */
#include <stdio.h>
static int reading[1000];

__attribute__((noinline)) static int above(const int *x, int n, int limit)
{
    int count = 0;
    for (int i = 0; i < n; i++)
        count += x[i] > limit;
    return count;
}

int main(void)
{
    puts("start");
    fflush(stdout);
    for (int i = 0; i < 1000; i++)
        reading[i] = i * 7 % 1000;
    printf("%d meters\n", above(reading, 1000, 500));
}
