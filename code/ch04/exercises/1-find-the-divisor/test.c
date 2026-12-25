#include "check.h"
unsigned first(unsigned);
int second(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        unsigned x = check_input(i);
        CHECK_SAME(first(x) * 12LL + x % 12, x, x);
        CHECK_SAME(second((int)x) * 25LL + (int)x % 25, (int)x, x);
    }
    return 0;
}
