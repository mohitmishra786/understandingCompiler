#include "check.h"
#include <stdbool.h>
uint32_t only_lowest(uint32_t), without_lowest(uint32_t), place_of_lowest_rs(uint32_t);
int is_power_of_two(uint32_t);
bool is_power_of_two_rs(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i) << random_below(32), lowest = 0;
        unsigned place = 32, ones = 0;
        for (unsigned n = 32; n-- > 0;)
            if (x >> n & 1) {
                lowest = (uint32_t)1 << n;
                place = n;
                ones++;
            }
        CHECK_SAME(only_lowest(x), lowest, x);
        CHECK_SAME(without_lowest(x), x - lowest, x);
        CHECK_SAME(place_of_lowest_rs(x), place, x);
        CHECK_SAME(is_power_of_two(x), ones == 1, x);
        CHECK_SAME(is_power_of_two_rs(x), ones == 1, x);
    }
    puts("ok");
}
