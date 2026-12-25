#include "check.h"
long three_and_one(long, long);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        long a = (int)check_input(i), b = (int)random_u32();
        CHECK_SAME(three_and_one(a, b), 3 * a + b, a);
    }
    return 0;
}
