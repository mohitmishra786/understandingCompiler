#include "check.h"
unsigned times_56(unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        unsigned x = check_input(i);
        CHECK_SAME(times_56(x), 56u * x, x);
    }
    return 0;
}
