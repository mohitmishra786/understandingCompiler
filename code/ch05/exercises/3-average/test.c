#include "check.h"
uint32_t average(uint32_t, uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t a = check_input(i), b = check_input(random_below(100));
        CHECK_SAME(average(a, b), (uint32_t)(((uint64_t)a + b) / 2), a);
    }
    return 0;
}
