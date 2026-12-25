#include "check.h"
int at(const int *, int, int, int);

int main(void)
{
    int *table = malloc(5 * sizeof *table);
    for (int i = 0; i < 5; i++)
        table[i] = 10 * i;
    for (int i = -3; i < 9; i++)
        CHECK_SAME(at(table, 5, i, -1), i < 0 || i >= 5 ? -1 : 10 * i, i);
    free(table);
    return 0;
}
