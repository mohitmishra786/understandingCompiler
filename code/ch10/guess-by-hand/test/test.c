#include "check.h"
#include "../c/guess.h"

int main(void)
{
    CHECK_SAME(wrong_last("yyyyyy"), 0, 0);
    CHECK_SAME(wrong_last("ynynyn"), 5, 1);
    CHECK_SAME(wrong_last("yyynyyyn"), 3, 2);
    CHECK_SAME(wrong_counter("yyyyyy"), 0, 3);
    CHECK_SAME(wrong_counter("yyynyyyn"), 2, 4);
    CHECK_SAME(wrong_counter("nnnn"), 1, 5);
    static char row[1001];
    for (int i = 0; i < 1000; i++)
        row[i] = i % 2 ? 'n' : 'y';
    CHECK_SAME(wrong_last(row), 999, 6);
    CHECK_SAME(wrong_history(row) < 8, 1, 7);
    puts("ok");
}
