#include "check.h"
int digit_value(int);

int main(void)
{
    for (int c = -300; c < 300; c++)
        CHECK_SAME(digit_value(c), c >= '0' && c <= '9' ? c - '0' : -1, c);
    return 0;
}
