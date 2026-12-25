#include "check.h"
int parking(int), ref_parking(int), minutes_per_week(void), ref_minutes_per_week(void);

int main(void)
{
    for (int i = 0; i < 200000; i++) {
        int minutes = (int)(random_u32() >> 4);
        CHECK_SAME(parking(minutes), 4 * (minutes - 15), minutes);
        CHECK_SAME(ref_parking(minutes), 4 * (minutes - 15), minutes);
    }
    CHECK_SAME(minutes_per_week(), 10080, 0);
    CHECK_SAME(ref_minutes_per_week(), 10080, 0);
    puts("ok");
}
