#include "check.h"
int may(void), must(void), cannot(int);

int main(void)
{
    static const int days[] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
    for (int m = 1; m <= 12; m++)
        CHECK_SAME(cannot(m), days[m - 1], m);
    CHECK_SAME(may(), 31, 0);
    CHECK_SAME(must(), 31, 0);
    puts("ok");
}
