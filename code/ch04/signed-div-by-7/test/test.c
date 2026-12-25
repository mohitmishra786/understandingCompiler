#include "check.h"
int seventh(int), seventh_by_hand(int), ref_seventh(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        CHECK_SAME(seventh(x), ref_seventh(x), x);
        CHECK_SAME(seventh_by_hand(x), ref_seventh(x), x);
    }
    for (int q = 0; q < 306783378; q += 511) {
        CHECK_SAME(seventh_by_hand(7 * q + 6), q, 7 * q + 6);
        CHECK_SAME(seventh_by_hand(-7 * q - 6), -q, -7 * q - 6);
        CHECK_SAME(seventh_by_hand(-7 * q - 7), -q - 1, -7 * q - 7);
    }
    puts("ok");
}
