/* The program of exercise 2. Do not change it: only flags.txt counts. */
#include <stdio.h>

static int seats(const unsigned long *row, int rows)
{
    int taken = 0;
    for (int i = 0; i < rows; i++)
        taken += __builtin_popcountl(row[i]);
    return taken;
}

int main(void)
{
    static unsigned long row[100];
    for (int i = 0; i < 100; i++)
        row[i] = i * 0x9E3779B97F4A7C15u;
    printf("%d\n", seats(row, 100));
}
