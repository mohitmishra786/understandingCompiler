#include "check.h"
int fare(int), ref_fare(int), fare_cpp(int), fare_rs(int);
static int logged, calls;
int log_fare(int cents);
int log_fare(int cents)
{
    logged = cents;
    calls++;
    return cents;
}

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int zones = random_below(20000000);
        int want = ref_fare(zones);
        CHECK_SAME(fare(zones), want, zones);
        CHECK_SAME(fare_cpp(zones), want, zones);
        CHECK_SAME(fare_rs(zones), want, zones);
        CHECK_SAME(logged, want, zones);
    }
    CHECK_SAME(calls, 4 * CHECK_RANDOM, 0);
    puts("ok");
}
