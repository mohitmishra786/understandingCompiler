#include "check.h"
int bill(int, int), ref_bill(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int hours = random_below(20000) - 10000, rate = random_below(20000) - 10000;
        CHECK_SAME(bill(hours, rate), ref_bill(hours, rate), hours);
    }
    puts("ok");
}
