#include "check.h"
int place_of_lowest(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i) << random_below(32);
        int want = 0;
        while (want < 32 && !(x >> want & 1))
            want++;
        CHECK_SAME(place_of_lowest(x), want, x);
    }
    return 0;
}
