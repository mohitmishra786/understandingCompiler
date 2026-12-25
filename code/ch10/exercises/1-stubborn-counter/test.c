#include <stdbool.h>
#include "check.h"
int wrong_guesses(const bool *jumped, int n);

int main(void)
{
    static bool row[2000];
    for (int i = 0; i < 2000; i++)
        row[i] = i % 4 != 3; /* a loop of four rounds */
    CHECK_SAME(wrong_guesses(row, 2000), 500, 0);
    for (int i = 0; i < 2000; i++)
        row[i] = i < 1000; /* first always, then never */
    CHECK_SAME(wrong_guesses(row, 2000), 2, 1);
    for (int i = 0; i < 2000; i++)
        row[i] = i >= 1000;
    CHECK_SAME(wrong_guesses(row, 2000), 3, 2);
    return 0;
}
