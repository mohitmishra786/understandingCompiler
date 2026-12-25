#include "check.h"
#include <stdbool.h>
bool fits_five(uint32_t), ref_fits_five(uint32_t), fits_five_by_hand(uint32_t), fits_five_rs(uint32_t);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        bool want = ref_fits_five(x);
        CHECK_SAME(fits_five(x), want, x);
        CHECK_SAME(fits_five_by_hand(x), want, x);
        CHECK_SAME(fits_five_rs(x), want, x);
        x -= x % 5;
        CHECK_SAME(fits_five_by_hand(x), true, x);
        CHECK_SAME(fits_five_by_hand(x + 1), x == UINT32_MAX, x);
    }
    puts("ok");
}
