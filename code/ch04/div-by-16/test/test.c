#include "check.h"
int sixteenth(int), ref_sixteenth(int), shifted(int);
int sixteenth_rs(int), sixteenth_floor_rs(int);
unsigned sixteenth_unsigned(unsigned), ref_sixteenth_unsigned(unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = i < 200 ? i - 100 : (int)check_input(i - 200);
        CHECK_SAME(sixteenth(x), ref_sixteenth(x), x);
        CHECK_SAME(sixteenth_rs(x), ref_sixteenth(x), x);
        CHECK_SAME(sixteenth_unsigned((unsigned)x), ref_sixteenth_unsigned((unsigned)x), x);
        int rest = x % 16; /* rounds towards zero, so correct it by hand */
        CHECK_SAME(shifted(x), ref_sixteenth(x) - (rest < 0), x);
        CHECK_SAME(sixteenth_floor_rs(x), shifted(x), x);
    }
    CHECK_SAME(shifted(-1), -1, -1);
    CHECK_SAME(sixteenth(-1), 0, -1);
    puts("ok");
}
