#include "check.h"
int days_before(int month);

int main(void)
{
    static const int want[] = {0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334, 365};
    for (int m = 0; m < 13; m++)
        CHECK_SAME(days_before(m), want[m], m);
    return 0;
}
