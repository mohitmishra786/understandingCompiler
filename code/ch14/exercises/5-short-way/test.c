#include "check.h"
struct step { int from, to; long count; };
void chain(int *next, int blocks, const struct step *steps, int n);

int main(void)
{
    int next[30];
    const struct step diamond[] = {{0, 2, 95}, {2, 3, 95}, {0, 1, 5}, {1, 3, 5}};
    chain(next, 4, diamond, 4);
    CHECK_BYTES(next, ((const int[]){2, -1, 3, -1}), 4 * sizeof *next, 0);
    const struct step loop[] = {{1, 2, 90}, {2, 1, 80}, {2, 3, 10}, {0, 1, 10}};
    chain(next, 4, loop, 4);
    CHECK_BYTES(next, ((const int[]){1, 2, 3, -1}), 4 * sizeof *next, 1);
    struct step way[29]; /* 0, 7, 14, 21, 28, 5, ... */
    for (int i = 0; i < 29; i++)
        way[i] = (struct step){i * 7 % 30, (i + 1) * 7 % 30, 100 - i};
    chain(next, 30, way, 29);
    for (int i = 0; i < 29; i++)
        CHECK_SAME(next[i * 7 % 30], (i + 1) * 7 % 30, i);
    CHECK_SAME(next[29 * 7 % 30], -1, 29);
}
