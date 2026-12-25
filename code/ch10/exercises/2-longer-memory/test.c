#include <stdbool.h>
#include "check.h"
int wrong_guesses(const bool *jumped, int n);

int main(void)
{
    static bool row[12000];
    for (int i = 0; i < 12000; i++)
        row[i] = i % 12 != 11; /* a thousand loops of 12 rounds */
    CHECK_SAME(wrong_guesses(row, 12000) < 100, true, 12);
    for (int i = 0; i < 12000; i++)
        row[i] = i % 5 != 4;
    CHECK_SAME(wrong_guesses(row, 12000) < 100, true, 5);
    for (int i = 0; i < 12000; i++)
        row[i] = random_u32() & 1; /* nobody can learn this */
    CHECK_SAME(wrong_guesses(row, 12000) > 5000, true, 0);
    return 0;
}
